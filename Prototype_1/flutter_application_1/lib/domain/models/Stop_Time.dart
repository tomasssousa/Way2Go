import 'Stop.dart';

class Stop_Time {
  final String tripID;
  final String arrivalTime;
  final String departureTime;
  final int stopID;
  final String stopSequence;
  final String? stopHeadsign;
  final String? pickupType;
  final String? dropoffType;
  final String? shapeDistTravel;

  Stop_Time(
      {required this.tripID,
      required this.arrivalTime,
      required this.departureTime,
      required this.stopID,
      required this.stopSequence,
      this.stopHeadsign,
      this.pickupType,
      this.dropoffType,
      this.shapeDistTravel});

  Stop findStopbyId(int stopID) {
    return Stop.stopMap[stopID] ??
        (throw Exception('Stop with ID $stopID not found'));
  }

  List<Stop_Time> filterStopTimesByStopID(
      List<Stop_Time> stopTimes, int stop_id) {
    return stopTimes.where((stopTime) => stopTime.stopID == stop_id).toList();
  }

  Stop_Time.defaultStopTime()
      : tripID = 'Default Trip',
        arrivalTime = '00:00:00',
        departureTime = '00:00:00',
        stopID = 0,
        stopSequence = '0',
        stopHeadsign = null,
        pickupType = null,
        dropoffType = null,
        shapeDistTravel = null;

  // Stop_Time class constructor
  factory Stop_Time.fromList(List<dynamic> row) {
    return Stop_Time(
      tripID: row[0],
      arrivalTime: row[1],
      departureTime: row[2],
      stopID: int.parse(row[3]),
      stopSequence: row[4],
    );
  }
}
