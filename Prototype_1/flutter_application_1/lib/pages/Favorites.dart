import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:Way2Go/pages/Schedule.dart';
import 'package:Way2Go/ui/widgets/AppBar.dart';
import 'package:Way2Go/domain/models/providers/FavoriteStopTimesProvider.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';
import 'package:provider/provider.dart';
import 'package:Way2Go/domain/models/Trip.dart';
import 'package:Way2Go/data/Trip_fetcher.dart';
import 'Timetable.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});
  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final TripsFetcher _tripsFetcher = TripsFetcher();

  Future<String?> getArrivalDest(String trip_id) async {
    final tripList = await _tripsFetcher.fetchTripsById(trip_id);

    if (tripList.isNotEmpty) {
      final trip = Trip.fromMap(tripList[0]);
      return trip.trip_headsign;
    }
    return null;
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

  @override
  Widget build(BuildContext context) {
    final favorites =
        context.watch<FavoriteStopTimesProvider>().favoriteStopTimes;
    return Scaffold(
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
      body: Container(
        width: double.infinity,
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(16.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SchedulePage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 12.0),
                    ),
                    child: Icon(Icons.arrow_back),
                  ),
                ),
              ],
            ),
            Expanded(
                child: favorites.isEmpty
                    ? Center(child: Text("No favorites yet!"))
                    : ListView.builder(
                        itemCount: favorites.length,
                        itemBuilder: (context, index) {
                          final stopTime = favorites[index];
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

                          /*
                          *Still need to fetch the Destination using the provided StopTime!
                          */
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: FutureBuilder<String?>(
                              future: getArrivalDest(stopTime.tripID),
                              builder: (context, snapshot) {
                                String destination = snapshot.data ?? "Unknown";
                                return _busTile(
                                    stopTime,
                                    stopTime.tripID.toString(),
                                    destination,
                                    minutes.toString() + " Minutes.");
                              },
                            ),
                          );
                        })),
          ],
        ),
      ),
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
              ))
        ],
      ),
    );
  }
}
