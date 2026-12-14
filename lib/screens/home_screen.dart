import 'package:flutter/material.dart';
import '../data/place_repository.dart';
import '../models/place.dart';
import 'place_detail_screen.dart';
import '../widgets/place_card.dart';
import '../widgets/place_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Future<List<Place>> _placesFuture = PlaceRepository().loadPlaces();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Heritage Trails TN')),
      body: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final places = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: places.length,
           itemBuilder: (context, index) {
  final place = places[index];
  return PlaceCard(
    place: place,
    index: index,
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PlaceDetailScreen(place: place),
        ),
      );
    },
  );
},
          );
        },
      ),
    );
  }
}