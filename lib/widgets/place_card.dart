import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/place.dart';
import 'place_image.dart';

class PlaceCard extends StatelessWidget {
  final Place place;
  final int index;
  final VoidCallback onTap;

  const PlaceCard({
    super.key,
    required this.place,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Hero(
                tag: 'place-${place.id}',
                child: PlaceImage(path: place.imagePath, height: 220),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                bottom: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.city,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      )
          .animate(delay: (index * 150).ms)
          .fadeIn(duration: 500.ms)
          .slideY(begin: 0.2, end: 0),
    );
  }
}