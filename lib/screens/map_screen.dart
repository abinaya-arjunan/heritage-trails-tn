import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import '../data/place_repository.dart';
import '../models/place.dart';
import '../theme/app_theme.dart';
import 'place_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Future<List<Place>> _placesFuture = PlaceRepository().loadPlaces();

  void _showPlace(Place place) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(place.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text('${place.city} • ${place.category}'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlaceDetailScreen(place: place),
                      ),
                    );
                  },
                  child: const Text('View details'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explore Map')),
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

          return FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(11.0, 78.7),
              initialZoom: 6.5,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.heritage_trails',
              ),
              MarkerLayer(
                markers: [
                  for (int i = 0; i < places.length; i++)
                    Marker(
                      point: LatLng(places[i].lat, places[i].lng),
                      width: 48,
                      height: 48,
                      child: GestureDetector(
                        onTap: () => _showPlace(places[i]),
                        child: const Icon(
                          Icons.location_on,
                          color: AppTheme.maroon,
                          size: 44,
                        ),
                      )
                          .animate(delay: (i * 200).ms)
                          .fadeIn()
                          .slideY(begin: -1, end: 0, curve: Curves.bounceOut),
                    ),
                ],
              ),
              const RichAttributionWidget(
                attributions: [
                  TextSourceAttribution('© OpenStreetMap contributors'),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}