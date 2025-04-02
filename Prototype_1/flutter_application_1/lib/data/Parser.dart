import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import '../domain/models/Stop.dart';
import '../domain/models/Stop_Time.dart';
import '../domain/models/Trip.dart';

// Function to load and parse the stops.txt text file
Future<List<Stop>> loadStops(String filepath) async {
  final file = File(filepath); // Load the stops.txt file
  List<String> lines = await file.readAsLines();
  List<Stop> parsed = [];

  for(var line in lines.skip(1)) {
    List<String> temp = line.split(',').toList();
    Stop parsing = Stop.fromList(temp);
    parsed.add(parsing);
  }

  return parsed;
}

// Function to load and parse the stop_times.txt text file
Future<List<Stop_Time>> loadStopTimes(String filepath) async {
  final file = File(filepath); // Load the stop_times.txt file
  List<String> lines = await file.readAsLines();
  List<Stop_Time> parsed = [];

  for(var line in lines.skip(1)) {
    List<String> temp = line.split(',').toList();
    Stop_Time parsing = Stop_Time.fromList(temp);
    parsed.add(parsing);
  }

  return parsed;
}

// Function to load and parse the trips.txt text file
Future<List<Trip>> loadTrips(String filepath) async {
  final file = File(filepath); // Load the trips.txt file
  List<String> lines = await file.readAsLines();
  List<Trip> parsed = [];

  for(var line in lines.skip(1)) {
    List<String> temp = line.split(',').toList();
    Trip parsing = Trip.fromList(temp);
    parsed.add(parsing);
  }

  return parsed;
}