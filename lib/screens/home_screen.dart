import 'package:material_ui/material_ui.dart';

import 'map_screen.dart';
import '../data/place_repository.dart';
import '../models/place.dart';
import '../widgets/place_card.dart';
import 'place_detail_screen.dart';
import 'favorites_screen.dart';
import 'passport_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/shimmer_list.dart';

import 'package:flutter_animate/flutter_animate.dart';

import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Future<List<Place>> _placesFuture = PlaceRepository().loadPlaces();
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Heritage Trails TN'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MapScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.quiz),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.approval),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PassportScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const ShimmerList();
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final allPlaces = snapshot.data!;

          // 'All' plus each unique category from the data
          final categories = [
            'All',
            ...allPlaces.map((p) => p.category).toSet(),
          ];

          // Keep only places that match the selected chip
          final places = _selectedCategory == 'All'
              ? allPlaces
              : allPlaces
                    .where((p) => p.category == _selectedCategory)
                    .toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                child:
                    Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Discover Tamil Nadu',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Temples, forts and palaces of the Tamil land',
                              style: TextStyle(color: Colors.black54),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: 60,
                              height: 3,
                              color: AppTheme.gold,
                            ),
                          ],
                        )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .slideX(begin: -0.1, end: 0),
              ),
              SizedBox(
                height: 56,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: _selectedCategory == category,
                        selectedColor: AppTheme.maroon,
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          color: _selectedCategory == category
                              ? AppTheme.cream
                              : AppTheme.maroon,
                          fontWeight: FontWeight.w600,
                        ),
                        checkmarkColor: AppTheme.cream,
                        onSelected: (_) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return PlaceCard(
                      key: ValueKey(place.id),
                      place: place,
                      index: index,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PlaceDetailScreen(place: place),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
