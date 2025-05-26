import 'package:Way2Go/domain/models/providers/FavoriteStopTimesProvider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import '../ui/widgets/AppBar.dart';
import '../ui/widgets/map.dart';
import 'package:provider/provider.dart';
import 'package:Way2Go/domain/models/Stop.dart';
import 'package:Way2Go/domain/models/providers/FilteredStopTimeProvider.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';
import 'package:Way2Go/domain/models/providers/Stop_Time_provider.dart';
import 'package:Way2Go/data/Stop_Times_fetcher.dart';
import 'package:Way2Go/data/Stops_fetcher.dart';
import 'package:Way2Go/data/Trip_fetcher.dart';
import 'package:Way2Go/domain/models/Trip.dart';
import 'Timetable.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});
  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int _currentIndex = 0; // set the default index for the Schedule page
  late List<Stop> stops; //stop list
  late List<Stop_Time> stopTimes; //Stop_Time list
  final StopTimesFetcher _stopTimesFetcher =
      StopTimesFetcher(); //an instance of the StopTimesFetcher!
  final StopsFetcher _stopsFetcher = StopsFetcher();
  final TripsFetcher _tripsFetcher = TripsFetcher();

  final TextEditingController searchController = TextEditingController();

  bool isLoading = true;
  FilteredStopTimeProvider? _filteredProvider;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //cache the previous reference
    _filteredProvider ??= context.read<FilteredStopTimeProvider>();
    //we need to define the context.read here since we can't do it inside de dispose method!
  }

  @override
  void dispose() {
    _filteredProvider?.clearFilteredStopTimes(
        notify:
            false); //clears the filterd times, so that it does not show again when leaving and coming back to the schedule page!
    searchController.dispose();
    super.dispose();
  }

  bool checkNumber(String input) {
    int? number = int.tryParse(input);

    if (number != null) {
      if (number % 2 == 0) {
        return true;
      }
      return false;
    }
    return false; // Default return value if input is not a number
  }

  Future<String?> getArrivalDest(String trip_id) async {
    final tripList = await _tripsFetcher.fetchTripsById(trip_id);

    if (tripList.isNotEmpty) {
      final trip = Trip.fromMap(tripList[0]);
      return trip.trip_headsign;
    }
    return null;
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    //main function to load the required data
    try {
      final stopData = await _stopsFetcher.fetchStops();

      stops = stopData.map((data) {
        return Stop(
          stopID: data['stop_id'],
          stopLat: data['stop_lat'],
          stopLon: data['stop_lon'],
          stopName: data['stop_name'],
          stopCode: data['stop_code'],
          stopDesc: data['stop_desc'],
          zoneID: data['zone_id'],
        );
      }).toList();

      // Debug message for stops
      print('Loaded ${stops.length} stops');
      if (stops.isEmpty) {
        print('No stops were loaded. Check the stops.txt file or fetch logic.');
      }

      for (var stop in stops) {
        Stop.addStop(stop);
      }
      print('stopMap contains ${Stop.stopMap.length}');

      /*
      // Load stops and stop times
      stops = await loadStops('assets/gtfs/stops.txt');
      print('Loaded ${stops.length} stops');
      for (var stop in stops) {
        Stop.addStop(stop);
      }
      */

      //Fetch stop times from Firebase
      final stoptimesData = await _stopTimesFetcher.fetchStopTimes();

      stopTimes = stoptimesData.map((data) {
        return Stop_Time(
          tripID: data['trip_id'],
          arrivalTime: data['departure_time'],
          departureTime: data['departure_time'],
          stopID: data['stop_id'],
          stopSequence: data['stop_sequence'],
          stopHeadsign: data['stop_headsign'],
          pickupType: data['pickup_type'],
          dropoffType: data['drop_off_type'],
          shapeDistTravel: data['shape_dist_traveled'],
        );
      }).toList();

      print('Loaded ${stopTimes.length} stop times');
      if (stopTimes.isEmpty) {
        print(
            'No stop times were loaded. Check the Firebase data or fetch logic.');
      }

      final stopTimeProvider =
          Provider.of<StopTimeProvider>(context, listen: false);
      stopTimeProvider.setStopTimes(stopTimes);

      setState(() {
        isLoading = false;
      });

      final querySnapshot =
          await FirebaseFirestore.instance.collection('stop_times2').get();
      print('stop_times2 document count: ${querySnapshot.docs.length}');
    } catch (e) {
      // Handle errors
      print('Error loading data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: commonAppBar(
        title: 'Hi User!',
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
              initialChildSize: 0.25,
              minChildSize: 0.1,
              maxChildSize: 0.8,
              builder: (context, scrollController) {
                final filteredStopTimes =
                    context.watch<FilteredStopTimeProvider>().filteredStopTimes;
                print(
                    'Filtered stop times in ScrolllableSheet: ${filteredStopTimes.length}');
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25)),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 10)
                    ],
                  ),
                  padding: EdgeInsets.all(16),
                  child: ListView(
                    controller: scrollController,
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
                        "Nearby transports",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 10,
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
                        ],
                      ),
                      Divider(),
                      if (filteredStopTimes.isEmpty)
                        Center(
                          child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 32),
                              child: Text(
                                "No Stop Times Yet!",
                                style: TextStyle(
                                    fontSize: 18, color: Colors.blueGrey),
                              )),
                        ),
                      // The bus tiles:
                      ...filteredStopTimes.isNotEmpty
                          ? (() {
                              List<Stop_Time> sortedStopTimes =
                                  List.from(filteredStopTimes);
                              sortedStopTimes.sort((a, b) {
                                List<String> aParts = a.arrivalTime.split(':');
                                List<String> bParts = b.arrivalTime.split(':');
                                int aMinutes = int.parse(aParts[0]) * 60 +
                                    int.parse(aParts[1]);
                                int bMinutes = int.parse(bParts[0]) * 60 +
                                    int.parse(bParts[1]);
                                return aMinutes.compareTo(bMinutes);
                              });

                              return List.generate(sortedStopTimes.length,
                                  (index) {
                                final stopTime = sortedStopTimes[index];
                                String arrivalTimeStr = stopTime.arrivalTime;
                                List<String> parts = arrivalTimeStr.split(':');
                                DateTime now = DateTime.now();
                                DateTime arrivalTime = DateTime(
                                  now.year,
                                  now.month,
                                  now.day,
                                  int.parse(parts[0]),
                                  int.parse(parts[1]),
                                  int.parse(parts[2]),
                                );

                                Duration diff = arrivalTime.difference(now);
                                int minutes = diff.inMinutes;

                                if (minutes < 0) {
                                  return const SizedBox.shrink();
                                }

                                String displayTime;
                                if (minutes > 90) {
                                  String hour = arrivalTime.hour
                                      .toString()
                                      .padLeft(2, '0');
                                  String minute = arrivalTime.minute
                                      .toString()
                                      .padLeft(2, '0');
                                  displayTime = "Arrives at $hour:$minute";
                                } else {
                                  displayTime = "$minutes min";
                                }

                                return FutureBuilder<String?>(
                                  future: getArrivalDest(stopTime.tripID),
                                  builder: (context, snapshot) {
                                    String destination =
                                        snapshot.data ?? "Unknown";
                                    return _busTile(
                                      stopTime,
                                      stopTime.tripID.toString(),
                                      destination,
                                      displayTime,
                                    );
                                  },
                                );
                              });
                            })()
                          : [],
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
              Navigator.pushReplacementNamed(context, '/schedule');
            } else if (index == 1) {
              Navigator.pushReplacementNamed(context, '/map');
            } else if (index == 2) {
              Navigator.pushReplacementNamed(context, '/favorites');
            }
          }),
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
        controller: searchController,
        onSubmitted: (value) async {
          //Find the stop ID by name
          print('User Submitted: $value');

          Stop stop = Stop.defaultStop();
          int? stopID = stop.getStopIDByName(value);

          if (stopID != null) {
            print('Stop ID found: $stopID');
            //filter stop times
            final stopTimesData =
                await _stopTimesFetcher.fetchStopTimesByStopId(stopID);

            List<Stop_Time> filteredStopTimes = stopTimesData.map((data) {
              return Stop_Time(
                tripID: data['trip_id'],
                arrivalTime: data['arrival_time'],
                departureTime: data['departure_time'],
                stopID: data['stop_id'] is int
                    ? data['stop_id']
                    : int.parse(data['stop_id'].toString()),
                stopSequence: data['stop_sequence'],
                stopHeadsign: data['stop_headsign'],
                pickupType: data['pickup_type'],
                dropoffType: data['drop_off_type'],
                shapeDistTravel: data['shape_dist_traveled'],
              );
            }).toList();

            print(
                'Filtered stop times: ${filteredStopTimes.length}'); // Debug print

            //now we need to update the provider
            context
                .read<FilteredStopTimeProvider>()
                .setFilteredStopTimes(filteredStopTimes);
          } else {
            print('No stop ID found for name: $value');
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
              borderSide: BorderSide.none),
        ),
        style: TextStyle(color: Colors.black),
      ),
    );
  }

  Padding _initialTitle() {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Center(
        child: Text(
          'Where do you want\nto go?',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Color(0xff415F74),
                offset: Offset(2.0, 2.0),
              )
            ],
          ),
        ),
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

  Widget _busTile(
      Stop_Time stopTime, String number, String destination, String time) {
    final favoritesProvider =
        Provider.of<FavoriteStopTimesProvider>(context, listen: false);
    final isFavorite = context
        .watch<FavoriteStopTimesProvider>()
        .favoriteStopTimes
        .contains(stopTime);
    print('Building bus tile: $number, $destination, $time'); // Debug print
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
              color:
                  checkNumber(number) == true ? Colors.deepPurple : Colors.teal,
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TimetablePage(tripID: stopTime.tripID),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text("View"),
          ),
          IconButton(
              onPressed: () {
                if (isFavorite) {
                  favoritesProvider.removeFromFavorites(stopTime);
                } else {
                  favoritesProvider.addtoFavorites(stopTime);
                }
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.redAccent,
              )

              /*If the number in the parameter in is the StopTimes favorites, then the heart will be full, if not then it will be just its border! */
              )
        ],
      ),
    );
  }
}
