import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 700),
          pageBuilder: (_, _, _) => const  OnboardingScreen(),
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.maroon,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.temple_hindu, size: 96, color: AppTheme.gold)
                .animate()
                .fadeIn(duration: 800.ms)
                .scale(
                  begin: const Offset(0.5, 0.5),
                  end: const Offset(1, 1),
                  curve: Curves.easeOutBack,
                  duration: 900.ms,
                ),
            const SizedBox(height: 24),
            const Text(
              'Heritage Trails TN',
              style: TextStyle(
                color: AppTheme.cream,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            )
                .animate(delay: 600.ms)
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.5, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Discover the land of temples',
              style: TextStyle(color: Colors.white70),
            ).animate(delay: 1100.ms).fadeIn(duration: 700.ms),
          ],
        ),
      ),
    );
  }
}