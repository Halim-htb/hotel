import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Map> _favorites = [];

  List<Map> get favorites => _favorites;

  bool isFavorite(Map item) {
    return _favorites.any((e) => e["image"] == item["image"]);
  }

  void toggleFavorite(Map item) {
    if (isFavorite(item)) {
      _favorites.removeWhere((e) => e["image"] == item["image"]);
    } else {
      _favorites.add(item);
    }
    notifyListeners();
  }
}
