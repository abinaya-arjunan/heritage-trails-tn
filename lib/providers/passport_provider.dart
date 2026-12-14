import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

class PassportProvider extends ChangeNotifier {
  final Box _box = Hive.box('passport');

  bool isVisited(String id) => _box.containsKey(id);

  int get count => _box.length;

  void toggle(String id) {
    if (isVisited(id)) {
      _box.delete(id);
    } else {
      _box.put(id, true);
    }
    notifyListeners();
  }
}