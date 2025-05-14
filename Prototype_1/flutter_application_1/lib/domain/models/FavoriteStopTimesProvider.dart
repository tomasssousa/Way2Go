import 'package:flutter/material.dart';
import 'package:Way2Go/domain/models/Stop_Time.dart';

class FavoriteStopTimesProvider extends ChangeNotifier {
  List<Stop_Time> _favoriteStopTimes = [];

  List<Stop_Time> get favoriteStopTimes =>
      List.unmodifiable(_favoriteStopTimes);

  void setFavoritesList(List<Stop_Time> stopTimes) {
    _favoriteStopTimes = stopTimes;
  }

  void addtoFavorites(Stop_Time stop_time) {
    if (!_favoriteStopTimes.contains(stop_time)) {
      _favoriteStopTimes.add(stop_time);
      notifyListeners();
    }
  }

  void removeFromFavorites(Stop_Time stop_time) {
    if (_favoriteStopTimes.contains(stop_time)) {
      _favoriteStopTimes.remove(stop_time);
      notifyListeners();
    }
  }

  void clearFavorites() {
    _favoriteStopTimes = [];
    notifyListeners();
  }
}
