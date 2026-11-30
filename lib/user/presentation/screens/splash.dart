
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:user_app/user/core/services/notification_service.dart';
// import 'user_login_screen.dart';
// import 'user_home_screen.dart';

// class Splash extends StatefulWidget {
//   const Splash({super.key});

//   @override
//   State<Splash> createState() => _SplashState();
// }

// class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _glowAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);

//     _glowAnimation = Tween<double>(begin: 0.4, end: 0.9).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );

//     _checkAuth();
//   }

//   Future<void> _checkAuth() async {
//     await Future.delayed(const Duration(seconds: 2)); // splash delay

//     final user = FirebaseAuth.instance.currentUser;

//     if (!mounted) return;

//     if (user != null) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const UserHomeScreen()),
//       );
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//       NotificationService.openPendingAppointment();
// });
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const UserLoginScreen()),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AnimatedBuilder(
//         animation: _glowAnimation,
//         builder: (context, child) {
//           return Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//                 colors: [
//                   Color(0xFF00C8FF),
//                   Color(0xFF0099CC),
//                 ],
//               ),
//             ),
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // 🔥 GLOWING LOGO
//                   Container(
//                     width: 130,
//                     height: 130,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(36),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.white.withOpacity(_glowAnimation.value),
//                           blurRadius: 40,
//                           spreadRadius: 5,
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.favorite_rounded,
//                       size: 64,
//                       color: Color(0xFF00C8FF),
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // 🔥 APP NAME
//                   const Text(
//                     'Medivo',
//                     style: TextStyle(
//                       fontSize: 38,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                       letterSpacing: 1.2,
//                     ),
//                   ),

//                   const SizedBox(height: 6),

//                   // ✨ TAGLINE
//                   const Text(
//                     'Care that connects',
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.white70,
//                       letterSpacing: 0.5,
//                     ),
//                   ),

//                   const SizedBox(height: 60),

//                   // ⏳ LOADER
//                   const SizedBox(
//                     width: 28,
//                     height: 28,
//                     child: CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 3,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:user_app/user/core/services/notification_service.dart';
import 'user_login_screen.dart';
import 'user_home_screen.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  // Brand colours (primary is unchanged, the rest add depth)
  static const Color _primary = Color(0xFF00C8FF);
  static const Color _light = Color(0xFF47DAFF);
  static const Color _deep = Color(0xFF0092C8);

  late final AnimationController _intro; // one-time entrance
  late final AnimationController _ambient; // slow breathing light

  @override
  void initState() {
    super.initState();

    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);

    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(milliseconds: 2400)); // splash delay

    final user = FirebaseAuth.instance.currentUser;

    if (!mounted) return;

    if (user != null) {
      Navigator.pushReplacement(
        context,
        _fadeRoute(const UserHomeScreen()),
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        NotificationService.openPendingAppointment();
      });
    } else {
      Navigator.pushReplacement(
        context,
        _fadeRoute(const UserLoginScreen()),
      );
    }
  }

  // Soft cross-fade instead of the default slide
  PageRoute<T> _fadeRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      ),
    );
  }

  @override
  void dispose() {
    _intro.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: _deep,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: _primary,
        body: AnimatedBuilder(
          animation: Listenable.merge([_intro, _ambient]),
          builder: (context, _) {
            final t = _intro.value;
            final breathe = Curves.easeInOut.transform(_ambient.value);

            final draw = const Interval(0.06, 0.62, curve: Curves.easeInOutCubic)
                .transform(t);
            final settle = const Interval(0.50, 0.80, curve: Curves.easeOutCubic)
                .transform(t);
            final nameIn = const Interval(0.50, 0.85, curve: Curves.easeOutCubic)
                .transform(t);
            final footerIn = const Interval(0.70, 1.0, curve: Curves.easeOut)
                .transform(t);

            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_light, _primary, _deep],
                  stops: [0.0, 0.5, 1.0],
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Light bloom behind the logo, slowly breathing
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0, -0.18),
                        radius: 0.75 + breathe * 0.08,
                        colors: [
                          Colors.white.withOpacity(0.28 + breathe * 0.08),
                          Colors.white.withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),

                  // Soft vignette to focus the eye
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment.center,
                        radius: 1.15,
                        colors: [Color(0x00000000), Color(0x2200608A)],
                        stops: [0.6, 1.0],
                      ),
                    ),
                  ),

                  SafeArea(
                    child: Column(
                      children: [
                        const Spacer(flex: 5),

                        // LOGO MARK: drawn stroke by stroke, then glows softly
                        CustomPaint(
                          size: const Size(132, 100),
                          painter: _MedivoMarkPainter(
                            progress: draw,
                            glow: settle,
                          ),
                        ),

                        const SizedBox(height: 36),

                        // APP NAME: light weight, wide tracking that tightens
                        Opacity(
                          opacity: nameIn,
                          child: Transform.translate(
                            offset: Offset(0, 12 * (1 - nameIn)),
                            child: Text(
                              'Medivo',
                              style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.w300,
                                color: Colors.white,
                                letterSpacing: 2.0 + 8 * (1 - nameIn),
                                height: 1.1,
                                shadows: [
                                  Shadow(
                                    color: _deep.withOpacity(0.28),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const Spacer(flex: 6),

                        // FOOTER
                        Opacity(
                          opacity: footerIn,
                          child: Column(
                            children: [
                              _buildLoader(),
                              const SizedBox(height: 20),
                              Text(
                                'Care that connects',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white.withOpacity(0.85),
                                  letterSpacing: 1.6,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 44),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Hairline loader that fills while the app checks sign-in
  Widget _buildLoader() {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 2400),
      curve: Curves.easeInOutCubic,
      builder: (context, progress, _) {
        return Container(
          width: 64,
          height: 2,
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Container(
            width: 64 * progress,
            height: 2,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.7),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// The "m" from the Medivo app icon, drawn in code (no image asset needed).
// [progress] draws it stroke by stroke, [glow] fades in its soft depth.
class _MedivoMarkPainter extends CustomPainter {
  const _MedivoMarkPainter({required this.progress, required this.glow});

  final double progress;
  final double glow;

  @override
  void paint(Canvas canvas, Size size) {
    // Same proportions as the app icon: the "m" is 1208 x 917
    canvas.save();
    canvas.scale(size.width / 1208, size.height / 917);
    canvas.translate(-362, -507);

    final leftArch = Path()
      ..moveTo(450, 1336)
      ..lineTo(450, 852)
      ..arcTo(
        Rect.fromCircle(center: const Offset(708, 852), radius: 258),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(966, 1336);

    final rightArch = Path()
      ..moveTo(966, 852)
      ..arcTo(
        Rect.fromCircle(center: const Offset(1224, 852), radius: 258),
        math.pi,
        math.pi,
        false,
      )
      ..lineTo(1482, 1336);

    final letter = Path();
    _addPartial(letter, leftArch, (progress / 0.6).clamp(0.0, 1.0));
    _addPartial(letter, rightArch, ((progress - 0.4) / 0.6).clamp(0.0, 1.0));

    // 1. Wide halo glow
    canvas.drawPath(
      letter,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 177
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.white.withOpacity(0.35 * glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 120),
    );

    // 2. Soft drop shadow for depth
    canvas.save();
    canvas.translate(0, 44);
    canvas.drawPath(
      letter,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 177
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFF006A9A).withOpacity(0.38)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 55),
    );
    canvas.restore();

    // 3. The mark itself: white fading to a pale ice tint
    final bounds = const Rect.fromLTWH(450, 594, 1032, 742);
    canvas.drawPath(
      letter,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 177
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Color(0xFFDDF7FF)],
        ).createShader(bounds),
    );

    canvas.restore();
  }

  void _addPartial(Path target, Path source, double amount) {
    if (amount <= 0) return;
    for (final metric in source.computeMetrics()) {
      target.addPath(
        metric.extractPath(0, metric.length * amount),
        Offset.zero,
      );
    }
  }

  @override
  bool shouldRepaint(_MedivoMarkPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.glow != glow;
}