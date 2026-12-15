import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../data/place_repository.dart';
import '../models/place.dart';
import '../providers/favorites_provider.dart';
import '../widgets/place_card.dart';
import 'place_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final Future<List<Place>> _placesFuture = PlaceRepository().loadPlaces();

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final saved = snapshot.data!
              .where((p) => favorites.isFavorite(p.id))
              .toList();

          if (saved.isEmpty) {
            return const Center(child: Text('No favorites yet. Tap a heart!'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: saved.length,
            itemBuilder: (context, index) {
              final place = saved[index];
              return PlaceCard(
                key: ValueKey(place.id),
                place: place,
                index: index,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlaceDetailScreen(place: place),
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