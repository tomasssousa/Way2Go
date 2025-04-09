import 'package:flutter_application_1/domain/models/Stop_Time_Provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../ui/widgets/map.dart';
import '../data/Parser.dart';
import '../domain/models/Stop_Time.dart';
import '../domain/models/Stop.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});
  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  //List<Stop_Time> stopTimes = [];
  //List<Stop> stops = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      //load the parsed elements
      List<Stop_Time> loadedStopTimes =
          await loadStopTimes('assets/gtfs/stop_times2.txt');
      List<Stop> loadedStops = await loadStops('assets/gtfs/stops.txt');

      final stopTimeProvider =
          Provider.of<StopTimeProvider>(context, listen: false);
      for (var stopTime in loadedStopTimes) {
        stopTimeProvider.addStopTime(stopTime);
      }
      //update the state
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      //in case of error
      print('Error loading data : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      backgroundColor: Color(0xff6D93AE),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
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
                          child: Consumer<StopTimeProvider>(
                              builder: (context, stopTimeProvider, child) {
                            final stopTimes = stopTimeProvider.stopTimes;

                            if (stopTimes.isEmpty) {
                              return const Center(
                                child: Text(
                                  "No buses available",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              );
                            }

                            return ListView.builder(
                                controller: scrollController,
                                itemCount: stopTimes.length,
                                itemBuilder: (context, index) {
                                  final stopTime = stopTimes[index];
                                  final stop = stopTime.findStopbyId();

                                  return _busTile(
                                    stopTime.tripID,
                                    stop?.stopName ?? "Unknown Stop",
                                    stopTime.arrivalTime,
                                  );
                                }

                                // children: [
                                //   Center(
                                //     child: Container(
                                //       width: 40,
                                //       height: 5,
                                //       margin: EdgeInsets.only(bottom: 12),
                                //       decoration: BoxDecoration(
                                //         color: Colors.grey[300],
                                //         borderRadius: BorderRadius.circular(10),
                                //       ),
                                //     ),
                                //   ),
                                //   Text(
                                //     "Nearby Buses",
                                //     style: TextStyle(
                                //         fontSize: 16, fontWeight: FontWeight.bold),
                                //   ),
                                //   SizedBox(
                                //     height: 8,
                                //   ),
                                //   Row(
                                //     children: [
                                //       Icon(Icons.location_on, color: Colors.purple),
                                //       SizedBox(
                                //         width: 4,
                                //       ),
                                //       Text(
                                //         "FEUP",
                                //         style: TextStyle(fontSize: 16),
                                //       ),
                                //       SizedBox(
                                //         width: 240,
                                //       ),
                                //       ElevatedButton(
                                //           onPressed: () {},
                                //           style: ElevatedButton.styleFrom(
                                //               fixedSize: Size(5, 5),
                                //               shape: RoundedRectangleBorder(
                                //                 borderRadius: BorderRadius.zero,
                                //               )),
                                //           child: Icon(Icons.settings)),
                                //     ],
                                //   ),
                                //   Divider(),
                                //   _busTile("204", "Foz", "5 minutes"),
                                //   _busTile("404", "TIC- Campanhã", "12 minutes"),
                                // ],
                                );
                          }));
                    })
              ],
            ),
    );
  }

  Container _searchField() {
    return Container(
      margin: EdgeInsets.only(left: 20, right: 20),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
            color: Color(0xff1D1617).withOpacity(0.11),
            blurRadius: 40,
            spreadRadius: 0.0),
      ]),
      child: TextField(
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
              color: Colors.deepPurple,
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
