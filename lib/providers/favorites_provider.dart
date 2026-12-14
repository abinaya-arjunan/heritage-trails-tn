import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class FavoritesProvider extends ChangeNotifier {
  final Box _box = Hive.box('favorites');

  List<String> get ids => _box.keys.cast<String>().toList();

  bool isFavorite(String id) => _box.containsKey(id);

  void toggle(String id) {
    if (isFavorite(id)) {
      _box.delete(id);
    } else {
      _box.put(id, true);
    }
    notifyListeners();
  }
}