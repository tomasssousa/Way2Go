import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import '../ui/widgets/AppBar.dart';
import '../ui/widgets/map.dart';
import 'package:provider/provider.dart';
import 'package:Way2Go/domain/models/Stop.dart';
import 'package:Way2Go/domain/models/FilteredStopTimeProvider.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';
import 'package:Way2Go/domain/models/Stop_Time_provider.dart';
import 'package:Way2Go/data/Parser.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});
  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int _currentIndex = 0; // set the default index for the Schedule page
  late List<Stop> stops;
  late List<Stop_Time> stopTimes;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      // Load stops and stop times
      stops = await loadStops('assets/gtfs/stops.txt');
      stopTimes = await loadStopTimes('assets/gtfs/stop_times.txt');

      for (var stop in stops) {
        Stop.addStop(stop);
      }

      // Add stop times to the provider
      final stopTimeProvider =
          Provider.of<StopTimeProvider>(context, listen: false);
      stopTimeProvider.setStopTimes(stopTimes);

      // Update the state to indicate loading is complete
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      // Handle errors
      print('Error loading data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        title: 'Hi Gustavo!',
        onLeadingTap: () {},
        leadingIconPath: 'assets/icons/person.svg',
        actions: [
          IconButton(
            onPressed: () {
              // Handle notifications icon tap
            },
            icon: SvgPicture.asset(
              'assets/icons/bell.svg',
              height: 20,
              width: 20,
            ),
            tooltip: 'Notifications',
          ),
        ],
      ),
      backgroundColor: Color(0xff6D93AE),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xff6D93AE),
                  Color(0xff415F74),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 20,
                ),
                _initialTitle(),
                const SizedBox(
                  height: 20,
                ),
                _searchField(),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text(
                        'Nearest Station',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              blurRadius: 10.0,
                              color: Color(0xff415F74),
                              offset: Offset(2.0, 2.0),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                Container(
                  height: 250,
                  child: MapWidget(),
                ),
              ],
            ),
          ),
          DraggableScrollableSheet(
              //where we will implement the screen with the stops
              initialChildSize: 0.15,
              minChildSize: 0.1,
              maxChildSize: 0.8,
              builder: (context, scrollController) {
                final filteredStopTimes =
                    context.watch<FilteredStopTimeProvider>().filteredStopTimes;
                return Container(
                  //the container with the bus stops
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25)),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ],
                  ),
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 5,
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      Text(
                        "Nearby Buses",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.purple),
                          SizedBox(
                            width: 4,
                          ),
                          Text(
                            "FEUP",
                            style: TextStyle(fontSize: 16),
                          ),
                          Spacer(),
                          ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  fixedSize: Size(5, 5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  )),
                              child: Icon(Icons.settings)),
                        ],
                      ),
                      Divider(),
                      Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          itemCount: filteredStopTimes.length,
                          itemBuilder: (context, index) {
                            final stopTime = filteredStopTimes[index];
                            return _busTile(
                              stopTime.tripID,
                              "Destination placeholder", // Replace with actual destination if available
                              stopTime.arrivalTime,
                            );
                          },
                        ),
                      ),
                      /*
                      _busTile("204", "Foz", "5 minutes"),
                      _busTile("404", "TIC- Campanhã", "12 minutes"),
                      */
                    ],
                  ),
                );
              })
        ],
      ),
      bottomNavigationBar: commonBottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });

            if (index == 0) {
              Navigator.pushReplacementNamed(context, '/home');
            } else if (index == 1) {
              Navigator.pushReplacementNamed(context, '/location');
            } else if (index == 2) {
              Navigator.pushReplacementNamed(context, '/favorites');
            }
          }),
    );
  }

  Container _searchField() {
    final TextEditingController searchController = TextEditingController();
    return Container(
      margin: EdgeInsets.only(left: 20, right: 20),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
            color: Color(0xff1D1617).withOpacity(0.11),
            blurRadius: 40,
            spreadRadius: 0.0),
      ]),
      child: TextField(
        controller: searchController,
        onSubmitted: (value) {
          //Find the stop ID by name
          Stop stop = Stop.defaultStop(); // Create an instance of Stop
          int? stopID = stop.getStopIDByName(value);

          if (stopID != null) {
            //filter stop times
            Stop_Time stopTime = Stop_Time.defaultStopTime();
            List<Stop_Time> filteredStopTimes =
                stopTime.filterStopTimesByStopID(
                    context.read<FilteredStopTimeProvider>().filteredStopTimes,
                    stopID);

            context
                .read<FilteredStopTimeProvider>()
                .setFilteredStopTimes(filteredStopTimes);
          } else {
            context.read<FilteredStopTimeProvider>().clearFilteredStopTimes();
          }
        },
        decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.all(15),
            hintText: 'Search Route',
            hintStyle: TextStyle(color: Color(0xff887B7B), fontSize: 14),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: SvgPicture.asset(
                'assets/icons/Search.svg',
                width: 15,
                height: 15,
              ),
            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none)),
      ),
    );
  }

  Padding _initialTitle() {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Text(
        'Where do you want\nto go?',
        style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w600,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Color(0xff415F74),
                offset: Offset(2.0, 2.0),
              )
            ]),
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      title: Text(
        'Hi Gustavo!',
        style: TextStyle(
            color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Color(0xff415F74),
      elevation: 0.0,
      leading: GestureDetector(
        onTap: () {},
        child: Container(
          width: 40,
          height: 40,
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xff537A95),
            borderRadius: BorderRadius.circular(60),
          ),
          child: SvgPicture.asset(
            'assets/icons/person.svg',
            height: 20,
            width: 20,
          ),
        ),
      ),
      /*
      actions: [
        GestureDetector(
          onTap: (){

          },
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            width: 37,
            decoration: BoxDecoration(
              color: Color(0xff537A95),
              borderRadius: BorderRadius.circular(60)
            ),
            child: SvgPicture.asset(
              'assets/icons/bell.svg',
              height: 20,
              width: 20,
            ),
          ),
        )
      ],
      */
    );
  }

  Widget _busTile(String number, String destination, String time) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: number == "204" ? Colors.deepPurple : Colors.teal,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              number,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            width: 12,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(destination,
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(
                  height: 4,
                ),
                Text("Arrives in $time", style: TextStyle(color: Colors.teal)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text("View"),
          )
        ],
      ),
    );
  }
}
