class Stop {
  final int stopID;
  final String? stopCode;
  final String stopName;
  final String? stop_Desc;
  final String stop_lat;
  final String stop_lon;
  final String zoneID;

  static Map<int, Stop> stopMap = {};

  Stop(
      {required this.stopID,
      this.stopCode,
      required this.stopName,
      this.stop_Desc,
      required this.stop_lat,
      required this.stop_lon,
      required this.zoneID});

  static void addStop(Stop stop) {
    stopMap[stop.stopID] = stop;
  }

  int getStopID() => this.stopID;
  String? getStopCode() => this.stopCode;
  String getStopName() => this.stopName;
  String? getStopDesc() => this.stop_Desc;
  String getStopLat() => this.stop_lat;
  String getStopLon() => this.stop_lon;
  String getZoneID() => this.zoneID;
}
