import '../../data/Stops_fetcher.dart';

class Stop {
  final int stopID;
  final String? stopCode;
  final String stopName;
  final String? stopDesc;
  final double stopLat;
  final double stopLon;
  final String zoneID;

  static Map<int, Stop> stopMap = {};

  Stop(
      {required this.stopID,
      this.stopCode,
      required this.stopName,
      this.stopDesc,
      required this.stopLat,
      required this.stopLon,
      required this.zoneID});

  static void addStop(Stop stop) {
    stopMap[stop.stopID] = stop;
  }

  int getStopID() => this.stopID;
  String? getStopCode() => this.stopCode;
  String getStopName() => this.stopName;
  String? getStopDesc() => this.stopDesc;
  double getStopLat() => this.stopLat;
  double getStopLon() => this.stopLon;
  String getZoneID() => this.zoneID;

  int? getStopIDByName(String stopName) {
    try {
      return stopMap.values
          .firstWhere(
              (stop) => stop.stopName.toLowerCase() == stopName.toLowerCase())
          .stopID;
    } catch (e) {
      return null;
    }
  }

  static String? getStopNameById(int stopId) {
    try {
      return stopMap[stopId]?.stopName ?? null;
    } catch (e) {
      print('Error getting stop name for ID $stopId: $e');
      return null;
    }
  }

  Stop.defaultStop()
      : stopID = 0,
        stopCode = null,
        stopName = 'Default Stop',
        stopDesc = null,
        stopLat = 0.0,
        stopLon = 0.0,
        zoneID = 'Default Zone';

  // Stop Class constructor
  factory Stop.fromList(List<dynamic> row) {
    if (row.length < 7) {
      throw ArgumentError('Invalid row data: $row');
    }
    return Stop(
      stopID: int.parse(row[0]),
      stopName: row[2],
      stopLat: row[4],
      stopLon: row[5],
      zoneID: row[6],
    );
  }

  static Future<void> initializeStops() async {
    final stopsFetcher = StopsFetcher();
    final stops = await stopsFetcher.fetchStops();
    stopMap.clear();
    for (var stop in stops) {
      stopMap[int.parse(stop['stop_id'].toString())] = Stop(
        stopID: int.parse(stop['stop_id'].toString()),
        stopCode: stop['stop_code'],
        stopName: stop['stop_name'],
        stopDesc: stop['stop_desc'],
        stopLat: double.parse(stop['stop_lat'].toString()),
        stopLon: double.parse(stop['stop_lon'].toString()),
        zoneID: stop['zone_id'],
      );
    }
  }
}
