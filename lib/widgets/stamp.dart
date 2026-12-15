import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class Stamp extends StatelessWidget {
  final String label;
  final double size;

  const Stamp({super.key, required this.label, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.maroon, width: 4),
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(10),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppTheme.maroon,
          fontWeight: FontWeight.bold,
          fontSize: size / 9,
        ),
      ),
    )
        .animate()
        .scale(
          begin: const Offset(2.5, 2.5),
          end: const Offset(1, 1),
          duration: 600.ms,
          curve: Curves.elasticOut,
        )
        .fadeIn(duration: 150.ms)
        .rotate(begin: -0.1, end: -0.05, duration: 600.ms);
  }
}