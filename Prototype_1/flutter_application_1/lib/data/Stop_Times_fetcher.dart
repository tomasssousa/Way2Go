import 'package:cloud_firestore/cloud_firestore.dart';

class StopTimesFetcher {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchStopTimes() async {
    try {
      QuerySnapshot querySnapshot =
          await _firestore.collection('stop_times2').get();
      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> fetchStopTimesByStopId(int stop_id) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('stop_times2')
          .where('stop_id', isEqualTo: stop_id)
          .get();

      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times by stop id');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> fetchStopTimesByTripId(
      String tripId) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('stop_times2')
          .where('trip_id', isEqualTo: tripId)
          .orderBy('stop_sequence')
          .get();

      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times by trip ID: $e');
      return [];
    }
  }
}
