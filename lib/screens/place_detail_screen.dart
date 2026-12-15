import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/place.dart';
import '../providers/favorites_provider.dart';
import '../providers/passport_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/place_image.dart';
import '../widgets/stamp.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final passport = context.watch<PassportProvider>();
    final isFav = favorites.isFavorite(place.id);
    final visited = passport.isVisited(place.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: AppTheme.maroon,
            foregroundColor: AppTheme.cream,
            actions: [
              IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                color: Colors.redAccent,
                onPressed: () => favorites.toggle(place.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                place.name,
                style: const TextStyle(fontSize: 16),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'place-${place.id}',
                    child: PlaceImage(path: place.imagePath, height: 340),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(place.category)),
                      const SizedBox(width: 8),
                      const Icon(Icons.place, size: 18, color: AppTheme.maroon),
                      const SizedBox(width: 4),
                      Text(place.city),
                    ],
                  ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 20),
                  Text(
                    'About',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ).animate(delay: 150.ms).fadeIn().slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 8),
                  Text(
                    place.description,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.3, end: 0),
                  const SizedBox(height: 32),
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
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}