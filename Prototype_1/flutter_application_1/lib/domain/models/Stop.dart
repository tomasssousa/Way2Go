class Stop {
  final int stopID;
  final String? stopCode;
  final String stopName;
  final String? stopDesc;
  final String stopLat;
  final String stopLon;
  final String zoneID;

  static Map<int, Stop> stopMap = {};

  Stop({
    required this.stopID,
    this.stopCode,
    required this.stopName,
    this.stopDesc,
    required this.stopLat,
    required this.stopLon,
    required this.zoneID
  });

  static void addStop(Stop stop) {
    stopMap[stop.stopID] = stop;
  }

  int getStopID() => this.stopID;
  String? getStopCode() => this.stopCode;
  String getStopName() => this.stopName;
  String? getStopDesc() => this.stopDesc;
  String getStopLat() => this.stopLat;
  String getStopLon() => this.stopLon;
  String getZoneID() => this.zoneID;

  // Stop Class constructor
  factory Stop.fromList(List<dynamic> row) {
    return Stop(
      stopID: int.parse(row[0]),
      stopName: row[2],
      stopLat: row[4],
      stopLon: row[5],
      zoneID: row[6],
    );
  }
}
