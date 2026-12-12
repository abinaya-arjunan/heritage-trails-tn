import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/place.dart';


class PlaceRepository {
  Future<List<Place>> loadPlaces() async {
    final String raw = await rootBundle.loadString('assets/data/places.json');
    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Place.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}