import 'package:material_ui/material_ui.dart';

class PlaceImage extends StatelessWidget {
  final String path;
  final double height;

  const PlaceImage({super.key, required this.path, required this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: height,
          width: double.infinity,
          color: Colors.brown.shade200,
          child: const Icon(Icons.temple_hindu, size: 48),
        );
      },
    );
  }
}