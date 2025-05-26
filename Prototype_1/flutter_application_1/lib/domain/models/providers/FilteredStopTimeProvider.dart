import 'package:flutter/material.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';

class FilteredStopTimeProvider extends ChangeNotifier {
  List<Stop_Time> _filteredStopTimes = [];

  List<Stop_Time> get filteredStopTimes =>
      List.unmodifiable(_filteredStopTimes);

  void setFilteredStopTimes(List<Stop_Time> stopTimes) {
    _filteredStopTimes = stopTimes;
    notifyListeners();
  }

  void clearFilteredStopTimes({bool notify = true}) {
    _filteredStopTimes = [];
    if (notify) notifyListeners();
  }
}
