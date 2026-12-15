import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/place.dart';
import '../providers/favorites_provider.dart';
import '../widgets/place_image.dart';
import 'package:flutter/services.dart';
import '../providers/passport_provider.dart';
import '../widgets/stamp.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final isFav = favorites.isFavorite(place.id);
    final passport = context.watch<PassportProvider>();
    final visited = passport.isVisited(place.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(place.name),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            color: Colors.red,
            onPressed: () => favorites.toggle(place.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'place-${place.id}',
              child: PlaceImage(path: place.imagePath, height: 260),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.name,
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text('${place.city} • ${place.category}'),
                  const SizedBox(height: 16),
                  Text(place.description),
                  const SizedBox(height: 24),
Center(
  child: visited
      ? Stamp(label: 'VISITED\n${place.name}')
      : ElevatedButton.icon(
          icon: const Icon(Icons.approval),
          label: const Text('Mark as visited'),
          onPressed: () {
            HapticFeedback.heavyImpact();
            passport.toggle(place.id);
          },
        ),
),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}