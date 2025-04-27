import 'package:flutter/material.dart';
import '../models/Stop_Time.dart';

class StopTimeProvider extends ChangeNotifier {
  List<Stop_Time> _stopTimes = [];

  List<Stop_Time> get stopTimes => List.unmodifiable(_stopTimes);

  void addStopTime(Stop_Time stopTime) {
    _stopTimes.add(stopTime);
    notifyListeners();
  }

  void removeStopTime(Stop_Time stopTime) {
    _stopTimes.remove(stopTime);
    notifyListeners();
  }

  Stop_Time? findStopTimeById(String tripID) {
    try {
      return _stopTimes.firstWhere((stopTime) => stopTime.tripID == tripID);
    } catch (e) {
      return null;
    }
  }

  void setStopTimes(List<Stop_Time> stopTimes) {
    _stopTimes = stopTimes;
  }

  void updateStopTime(String tripID, Stop_Time updatedStopTime) {
    final index =
        _stopTimes.indexWhere((stopTime) => stopTime.tripID == tripID);
    if (index != -1) {
      _stopTimes[index] = updatedStopTime;
      notifyListeners();
    }
  }
}
