import 'package:flutter/material.dart';
import 'package:Way2Go/ui/widgets/AppBar.dart';
import 'package:Way2Go/data/Trip_fetcher.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';
import 'package:Way2Go/domain/models/Stop.dart';
import 'package:Way2Go/domain/models/Stop_Times_fetcher.dart';


class TimetablePage extends StatefulWidget {
  final String tripID;
  
  const TimetablePage({super.key, required this.tripID});

  @override
  State<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends State<TimetablePage> {
  int _currentIndex = 0;
  final StopTimesFetcher _stopTimesFetcher = StopTimesFetcher();
  List<Stop_Time> stopTimes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStopTimes();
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

  Future<void> _loadStopTimes() async {
    try {
      final stopTimesData = await _stopTimesFetcher.fetchStopTimesByTripId(widget.tripID);
      setState(() {
        stopTimes = stopTimesData.map((data) {
          return Stop_Time(
            tripID: data['trip_id'],
            arrivalTime: data['arrival_time'],
            departureTime: data['departure_time'],
            stopID: data['stop_id'],
            stopSequence: data['stop_sequence'],
            stopHeadsign: data['stop_headsign'],
            pickupType: data['pickup_type'],
            dropoffType: data['drop_off_type'],
            shapeDistTravel: data['shape_dist_traveled'],
          );
        }).toList();
        isLoading = false;
      });
    } catch (e) {
      print('Error loading stop times: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Timetable for Trip ${widget.tripID}',
      style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Color(0xff415F74),
    ),
    backgroundColor: Colors.white,
    body: Container(
      color: Colors.white,
      child: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: stopTimes.length,
              itemBuilder: (context, index) {
                final stopTime = stopTimes[index];
                return _busTile(
                  context,
                  stopTime.stopID.toString(),
                  Stop.getStopNameById(stopTime.stopID) ?? "Unknown Stop",
                  stopTime.arrivalTime,
                );
              },
            ),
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
        }
      ),
    );
  }

  Widget _busTile(BuildContext context, String number, String destination, String time) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: checkNumber(number) ? Color(0xff537A95) : Color(0xff415F74),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              number,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  destination,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  "Arrives in $time",
                  style: TextStyle(color: Color(0xff415F74)),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TimetablePage(tripID: number),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff415F74),
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: Text("View", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}