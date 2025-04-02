import 'dart:async';
import 'dart:ffi';
import 'dart:io';

// Stop Class
class Stop {
  final int stop_id;
  final int? stop_code;
  final String stop_name;
  final String? stop_desc;
  final double stop_lat;
  final double stop_lon;
  final String? zone_id;
  final String? stop_url;

  Stop({
    required this.stop_id,
    this.stop_code,
    required this.stop_name,
    this.stop_desc,
    required this.stop_lat,
    required this.stop_lon,
    this.zone_id,
    this.stop_url,
  });

  // Stop Class constructor
  factory Stop.fromList(List<dynamic> row) {
    return Stop(
      stop_id: int.parse(row[0]),
      stop_name: row[2],
      stop_lat: double.parse(row[4]),
      stop_lon: double.parse(row[5]),
    );
  }
}

// StopTime Class
class StopTime {
  final String trip_id;
  final String arrival_time;
  final String departure_time;
  final int stop_id;
  final int stop_sequence;
  final String? stop_headsign;
  final int? pickup_type;
  final int? drop_off_type;
  final int? shape_dist_traveled;

  StopTime({
    required this.trip_id,
    required this.arrival_time,
    required this.departure_time,
    required this.stop_id,
    required this.stop_sequence,
    this.stop_headsign,
    this.pickup_type,
    this.drop_off_type,
    this.shape_dist_traveled,
  });

  // StopTime Class constructor
  factory StopTime.fromList(List<dynamic> row) {
    return StopTime(
      trip_id: row[0],
      arrival_time: row[1],
      departure_time: row[2],
      stop_id: int.parse(row[3]),
      stop_sequence: int.parse(row[4]),
    );
  }
}

// Trip Class
class Trip {
  final Char route_id;
  final String service_id;
  final String trip_id;
  final String trip_headsign;
  final int direction_id;
  final int? block_id;
  final String shape_id;

  Trip({
    required this.route_id,
    required this.service_id,
    required this.trip_id,
    required this.trip_headsign,
    required this.direction_id,
    this.block_id,
    required this.shape_id,
  });

  // Trip Class constructor
  factory Trip.fromList(List<dynamic> row) {
    return Trip(
      route_id: row[0],
      service_id: row[1],
      trip_id: row[2],
      trip_headsign: row[3],
      direction_id: int.parse(row[4].toString()),
      shape_id: row[6],
    );
  }
}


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
Future<List<StopTime>> loadStopTimes(String filepath) async {
  final file = File(filepath); // Load the stop_times.txt file
  List<String> lines = await file.readAsLines();
  List<StopTime> parsed = [];

  for(var line in lines.skip(1)) {
    List<String> temp = line.split(',').toList();
    StopTime parsing = StopTime.fromList(temp);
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