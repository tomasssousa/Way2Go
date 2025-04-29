import 'package:cloud_firestore/cloud_firestore.dart';

class TripsFetcher {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchTrips() async {
    try {
      QuerySnapshot querySnapshot = await _firestore.collection('trips').get();
      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times: $e');
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> fetchTripsById(String trip_id) async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection('trips')
          .where('trip_id', isEqualTo: trip_id)
          .get();

      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times by stop id');
      return [];
    }
  }
}
