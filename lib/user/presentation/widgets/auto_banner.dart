// ════════════════════════════════════════════════════════════════════
//  AUTO BANNER SLIDER
// ════════════════════════════════════════════════════════════════════
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AutoBannerSlider extends StatefulWidget {
  const AutoBannerSlider();

  @override
  State<AutoBannerSlider> createState() => _AutoBannerSliderState();
}

class _AutoBannerSliderState extends State<AutoBannerSlider> {
  final PageController _controller = PageController();
  int _current = 0;
  Timer? _timer;

  static const _banners = [
    _BannerData(
      title: 'Your Health,\nOur Priority',
      subtitle: 'Book a certified specialist\nin under 2 minutes',
      emoji: '🩺',
      gradientStart: Color(0xFF00C8FF),
      gradientEnd: Color(0xFF0077CC),
      badge: 'Book Now',
    ),
    _BannerData(
      title: '500+ Expert\nDoctors Online',
      subtitle: 'Consult from home, anytime\nyou need care',
      emoji: '👨‍⚕️',
      gradientStart: Color(0xFF7B61FF),
      gradientEnd: Color(0xFF5040CC),
      badge: 'Explore',
    ),
    _BannerData(
      title: 'Free First\nConsultation',
      subtitle: 'For new users — get your\nfirst visit at no cost',
      emoji: '🎁',
      gradientStart: Color(0xFF00C9A7),
      gradientEnd: Color(0xFF007A65),
      badge: 'Claim Offer',
    ),
    _BannerData(
      title: 'AI Symptom\nChecker',
      subtitle: 'Describe how you feel &\nget instant AI insights',
      emoji: '🤖',
      gradientStart: Color(0xFFFF7043),
      gradientEnd: Color(0xFFCC4A1A),
      badge: 'Check Now',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      final next = (_current + 1) % _banners.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 183,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _banners.length,
            itemBuilder: (_, i) => _buildSlide(_banners[i]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _current ? 22 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: i == _current
                    ? const Color(0xFF00C8FF)
                    : const Color(0xFFCCE8F4),
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildSlide(_BannerData data) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [data.gradientStart, data.gradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: data.gradientStart.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Positioned(
            right: 20,
            bottom: -40,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.07),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        data.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          height: 1.25,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data.subtitle,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          data.badge,
                          style: TextStyle(
                            color: data.gradientStart,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(data.emoji, style: const TextStyle(fontSize: 62)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerData {
  final String title;
  final String subtitle;
  final String emoji;
  final Color gradientStart;
  final Color gradientEnd;
  final String badge;

  const _BannerData({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.gradientStart,
    required this.gradientEnd,
    required this.badge,
  });
}