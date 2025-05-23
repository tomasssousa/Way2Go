import 'package:cloud_firestore/cloud_firestore.dart';

class TimetableFetcher {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchStopTimesForTrip(
      String tripId) async {
    final query = await _firestore
        .collection('stop_times2')
        .where('trip_id', isEqualTo: tripId)
        .get();

    return query.docs.map((doc) => doc.data()).toList();
  }

  Future<String?> fetchStopName(String stopId) async {
    final doc = await _firestore.collection('stops').doc(stopId).get();
    final data = doc.data();
    if (doc.exists && data != null && data.containsKey('stop_name')) {
      return data['stop_name'] as String?;
    }
    return null;
  }
}
