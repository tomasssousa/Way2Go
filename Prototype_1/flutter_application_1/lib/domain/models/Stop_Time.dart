import 'Stop.dart';

class Stop_Time {
  final String tripId;
  final String arrival_time;
  final String departure_time;
  final int stopID;
  final String stopSequence;
  final String? stop_headsign;
  final String? pickup_type;
  final String? dropoff_type;
  final String? shape_dist_travel;

  Stop_Time(
      {required this.tripId,
      required this.arrival_time,
      required this.departure_time,
      required this.stopID,
      required this.stopSequence,
      this.stop_headsign,
      this.pickup_type,
      this.dropoff_type,
      this.shape_dist_travel});

  Stop findStopbyId(int stopID) {
    return Stop.stopMap[stopID] ??
        (throw Exception('Stop with ID $stopID not found'));
  }
}
