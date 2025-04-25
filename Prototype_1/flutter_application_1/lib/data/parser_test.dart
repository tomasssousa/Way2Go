import 'Parser.dart';
import '../domain/models/Stop.dart';
import '../domain/models/Stop_Time.dart';
import '../domain/models/Trip.dart';

void main() async {

  final stops = await loadStops('../../assets/gtfs/stops.txt');

  print('Metro |Stations');
  for (var stop in stops.take(500)) {
    print('ID: ${stop.stopID}, Name: ${stop.stopName}, Zone: ${stop.zoneID}');
  }

/* 
  //get stopTimes for corresponding stopID
  final stops = await loadStops('../../assets/gtfs/stops.txt');
  final stopTimes = await loadStopTimes('../../assets/gtfs/stop_times.txt');

  int targetStopID = 5705;
  final timesForStop =
  stopTimes.where((st) => st.stopID == targetStopID).toList();
  
  print('Stop Times for Stop ID $targetStopID:');
  for (var st in timesForStop) {
    print(
        'Trip ID: ${st.tripID}, Arrival Time: ${st.arrivalTime}, Next Stop : ${st.stopSequence}');
  } */


}
