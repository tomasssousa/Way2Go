import 'package:cloud_firestore/cloud_firestore.dart';

class StopsFetcher {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchStops() async {
    try {
      QuerySnapshot querySnapshot = await _firestore.collection('stops').get();
      return querySnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .toList();
    } catch (e) {
      print('Error fetching stop times: $e');
      return [];
    }
  }
}
