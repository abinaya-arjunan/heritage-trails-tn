import 'package:flutter/material.dart';
import '../models/place.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Temporary hardcoded data. We'll replace this with the JSON file later.
  final List<Place> places = const [
    Place(
      id: '1',
      name: 'Brihadeeswarar Temple',
      city: 'Thanjavur',
      category: 'Temples',
      description: '',
      imagePath: '',
    ),
    Place(
      id: '2',
      name: 'Meenakshi Amman Temple',
      city: 'Madurai',
      category: 'Temples',
      description: '',
      imagePath: '',
    ),
    Place(
      id: '3',
      name: 'Shore Temple',
      city: 'Mahabalipuram',
      category: 'Temples',
      description: '',
      imagePath: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Heritage Trails TN')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: places.length,
        itemBuilder: (context, index) {
          final place = places[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 160,
                  color: Colors.brown.shade200,
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place.name,
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(place.city),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}