import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen.dart';

class GopuramPainter extends CustomPainter {
  final double progress; // 0 to 1

  GopuramPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    const tiers = 7;
    final cx = size.width / 2;
    final platformH = size.height * 0.07;
    final tierH = size.height * 0.108;
    const darkGold = Color(0xFFB8860B);

    // Platform at the bottom
    final pt = (progress * 8).clamp(0.0, 1.0);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height - platformH, size.width, platformH),
      Paint()..color = darkGold.withValues(alpha: pt),
    );

    // Tiers, from bottom to top
    for (int i = 0; i < tiers; i++) {
      final t = (progress * (tiers + 1) - i).clamp(0.0, 1.0);
      if (t <= 0) continue;

      final w = size.width * (1 - i * 0.11);
      final topW = w * 0.88;
      final bottomY = size.height - platformH - i * tierH;
      final topY = bottomY - tierH;
      final lift = (1 - t) * 16; // slides up as it appears

      final path = Path()
        ..moveTo(cx - w / 2, bottomY + lift)
        ..lineTo(cx + w / 2, bottomY + lift)
        ..lineTo(cx + topW / 2, topY + lift)
        ..lineTo(cx - topW / 2, topY + lift)
        ..close();

      canvas.drawPath(
        path,
        Paint()..color = AppTheme.gold.withValues(alpha: t),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = darkGold.withValues(alpha: t)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );

      // Small doors/windows on each tier
      final door = Paint()..color = AppTheme.maroon.withValues(alpha: t);
      for (final dx in [-0.28, 0.0, 0.28]) {
        final dw = w * (dx == 0.0 ? 0.12 : 0.07);
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset(cx + w * dx, bottomY - tierH * 0.45 + lift),
            width: dw,
            height: tierH * 0.5,
          ),
          door,
        );
      }
    }

    // Kalasam (the golden top), appears at the end
    final kt = ((progress - 0.8) / 0.2).clamp(0.0, 1.0);
    if (kt > 0) {
      final topY = size.height - platformH - tiers * tierH;
      final topW = size.width * (1 - tiers * 0.11);
      final gold = Paint()..color = AppTheme.gold.withValues(alpha: kt);

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(cx, topY),
          width: topW * 0.6,
          height: tierH * 1.1,
        ),
        gold,
      );
      for (int k = 0; k < 3; k++) {
        canvas.drawCircle(Offset(cx, topY - 22 - k * 9), 4 - k * 0.8, gold);
      }
    }
  }

  @override
  bool shouldRepaint(GopuramPainter old) => old.progress != progress;
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    Future.delayed(const Duration(milliseconds: 3800), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 700),
          pageBuilder: (_, _, _) => const OnboardingScreen(),
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3D0F17), AppTheme.maroon, Color(0xFFB5532A)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  size: const Size(200, 240),
                  painter: GopuramPainter(
                    Curves.easeInOut.transform(_controller.value),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),
            const Text(
              'HERITAGE TRAILS TN',
              style: TextStyle(
                color: AppTheme.cream,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            )
                .animate(delay: 1800.ms)
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.5, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Discover the land of temples',
              style: TextStyle(color: Colors.white70),
            ).animate(delay: 2400.ms).fadeIn(duration: 700.ms),
          ],
        ),
      ),
    );
  }
}