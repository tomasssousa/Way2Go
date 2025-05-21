import 'package:flutter/material.dart';
import 'package:Way2Go/ui/widgets/AppBar.dart';
import 'package:Way2Go/data/Timetable_fetcher.dart';

class TimetablePage extends StatefulWidget {
  final String tripID;
  const TimetablePage({super.key, required this.tripID});

  @override
  State<TimetablePage> createState() => _TimetablePageState();
}

class _TimetablePageState extends State<TimetablePage> {
  final TimetableFetcher _fetcher = TimetableFetcher();
  List<Map<String, dynamic>> stopTimes = [];
  bool isLoading = true;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final stops = await _fetcher.fetchStopTimesForTrip(widget.tripID);
      setState(() {
        stopTimes = stops;
        _sortStopTimesByArrivalTime();
        isLoading = false;
      });
    } catch (e) {
      print("Error loading data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  void _sortStopTimesByArrivalTime() {
    stopTimes.sort((a, b) {
      final aParts = (a['arrival_time'] as String).split(':');
      final bParts = (b['arrival_time'] as String).split(':');
      if (aParts.length < 2 || bParts.length < 2) return 0;
      final aMinutes = int.parse(aParts[0]) * 60 + int.parse(aParts[1]);
      final bMinutes = int.parse(bParts[0]) * 60 + int.parse(bParts[1]);
      return aMinutes.compareTo(bMinutes);
    });
  }

  Future<String> _getStopName(String stopId) async {
    final name = await _fetcher.fetchStopName(stopId);
    return name ?? "Unknown";
  }

  String _minutesToArrival(String arrivalTime) {
    final now = TimeOfDay.now();
    final parts = arrivalTime.split(':');
    if (parts.length < 2) return "N/A";
    final arrival = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
    final nowMinutes = now.hour * 60 + now.minute;
    final arrivalMinutes = arrival.hour * 60 + arrival.minute;
    final diff = arrivalMinutes - nowMinutes;
    if (diff > 90) {
      // Show "Arrives at HH:MM"
      final hour = arrival.hour.toString().padLeft(2, '0');
      final minute = arrival.minute.toString().padLeft(2, '0');
      return "Arrives at $hour:$minute";
    }
    if (diff < 0) {
      return "Departed";
    }
    return "Arives in $diff minutes";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Timetable for Trip ${widget.tripID}',
          style: TextStyle(
            color: Colors.black, 
            fontSize: 12, 
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xff415F74),
      ),
      backgroundColor: Colors.white,
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: stopTimes.length,
              itemBuilder: (context, index) {
                final stopTime = stopTimes[index];
                return FutureBuilder<String>(
                  future: _getStopName(stopTime['stop_id'].toString()),
                  builder: (context, snapshot) {
                    final stopName = snapshot.data ?? "Loading...";
                    return ListTile(
                      title: Text(stopName),
                      subtitle: Text(
                        "${_minutesToArrival(stopTime['arrival_time'])}",
                      ),
                    );
                  },
                );
              },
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
            Navigator.pushReplacementNamed(context, '/location');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/favorites');
          }
        },
      ),
    );
  }
}