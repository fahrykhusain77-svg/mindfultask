// lib/pages/landing_page.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'login_page.dart';
import 'register_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  static const double sectionSpacing = 100;
  static const double itemSpacing = 32;
  static const double textSpacing = 16;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: Colors.white,
      // NAVBAR
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        titleSpacing: 0,
        title: FadeInDown(
          duration: const Duration(milliseconds: 800),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF6366F1).withAlpha(40),
                            blurRadius: 15,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.bookmark_added,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Mindfultask",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    FadeInRight(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 200),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF6B7280),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          "Sign In",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FadeInRight(
                      duration: const Duration(milliseconds: 600),
                      delay: const Duration(milliseconds: 300),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RegisterPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4F46E5),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                        ),
                        child: const Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),

      // BODY
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ⭐ HERO SECTION
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : 80,
                vertical: sectionSpacing,
              ),
              child: Column(
                children: [
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: const Color(0xFFC7D2FE),
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        "✨ Mindful living for the digital world",
                        style: TextStyle(
                          color: const Color(0xFF4F46E5),
                          fontWeight: FontWeight.w600,
                          fontSize: isMobile ? 15 : 17,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    delay: const Duration(milliseconds: 100),
                    child: Text(
                      "Your Personal Journey,\nOrganized Beautifully",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 40 : 64,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF111827),
                        height: 1.1,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: textSpacing),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    delay: const Duration(milliseconds: 200),
                    child: SizedBox(
                      width: isMobile ? double.infinity : 800,
                      child: Text(
                        "Mindfultask is the ultimate bullet journal app that helps you document, reflect, and embrace your personal journey with beautiful organization and mindful design.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isMobile ? 18 : 22,
                          height: 1.7,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: itemSpacing),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    delay: const Duration(milliseconds: 300),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4F46E5),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 36,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 2,
                            shadowColor: const Color.fromARGB(77, 79, 70, 229),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Learn More",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 12),
                              Icon(Icons.arrow_forward, size: 22),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF4F46E5),
                            side: const BorderSide(
                              color: Color(0xFF4F46E5),
                              width: 2,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 36,
                              vertical: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Icon(Icons.play_circle_outline, size: 22),
                              SizedBox(width: 8),
                              Text(
                                "Get Started",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ⭐ FEATURES SECTION
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : 80,
                vertical: sectionSpacing,
              ),
              color: const Color(0xFFF9FAFB),
              child: Column(
                children: [
                  FadeIn(
                    duration: const Duration(milliseconds: 800),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(
                        "Why Choose Mindfultask",
                        style: TextStyle(
                          color: const Color(0xFF92400E),
                          fontWeight: FontWeight.w600,
                          fontSize: isMobile ? 15 : 17,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      "Designed for Mindful Productivity",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: isMobile ? 36 : 48,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ),
                  const SizedBox(height: textSpacing),
                  FadeInUp(
                    duration: const Duration(milliseconds: 800),
                    delay: const Duration(milliseconds: 100),
                    child: SizedBox(
                      width: isMobile ? double.infinity : 700,
                      child: Text(
                        "Experience the perfect blend of simplicity, beauty, and functionality in one powerful app",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isMobile ? 18 : 20,
                          height: 1.6,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),

                  // Feature Cards dengan staggered animation
                  if (isMobile)
                    Column(children: _buildFeatureCards(isMobile, true))
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildFeatureCards(isMobile, false),
                    ),

                  const SizedBox(height: 80),

                  // ⭐ CTA SECTION
                  FadeIn(
                    duration: const Duration(milliseconds: 1000),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(64),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(36),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(77, 99, 102, 241),
                            blurRadius: 40,
                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          FadeInUp(
                            duration: const Duration(milliseconds: 800),
                            child: Text(
                              "Start Your Mindful Journey Today",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isMobile ? 36 : 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: textSpacing),
                          FadeInUp(
                            duration: const Duration(milliseconds: 800),
                            delay: const Duration(milliseconds: 100),
                            child: SizedBox(
                              width: isMobile ? double.infinity : 700,
                              child: Text(
                                "Join thousands of users who have transformed their daily routines with Mindfultask. Free 14-day trial, no credit card required.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isMobile ? 18 : 20,
                                  height: 1.6,
                                  color: const Color.fromARGB(
                                    229,
                                    255,
                                    255,
                                    255,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                          FadeInUp(
                            duration: const Duration(milliseconds: 800),
                            delay: const Duration(milliseconds: 200),
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterPage(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF4F46E5),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 52,
                                  vertical: 22,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                "Get Started For Free",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          FadeInUp(
                            duration: const Duration(milliseconds: 800),
                            delay: const Duration(milliseconds: 300),
                            child: Text(
                              "No credit card required • Cancel anytime",
                              style: TextStyle(
                                color: const Color.fromARGB(204, 255, 255, 255),
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ⭐ FOOTER
            FadeIn(
              duration: const Duration(milliseconds: 800),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.bookmark_added,
                              size: 28,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "Mindfultask",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      "Made with ❤️ in Pamekasan, Indonesia",
                      style: TextStyle(
                        color: const Color(0xFF6B7280),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "© 2025 Mindfultask. All rights reserved.",
                      style: TextStyle(
                        color: const Color(0xFF9CA3AF),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildFeatureCards(bool isMobile, bool isColumn) {
    final features = [
      {
        'icon': Icons.bolt_rounded,
        'color': const Color(0xFF10B981),
        'title': 'Simple & Intuitive',
        'description':
            'Write all your tasks in a few clicks with our clean, distraction-free interface designed for focus.',
        'delay': 0,
      },
      {
        'icon': Icons.palette_rounded,
        'color': const Color(0xFF8B5CF6),
        'title': 'Beautifully Organized',
        'description':
            'Not just words on a screen – tasks are beautifully displayed and neatly organized for visual clarity.',
        'delay': 100,
      },
      {
        'icon': Icons.public_rounded,
        'color': const Color(0xFFF59E0B),
        'title': 'Access Anywhere',
        'description':
            'Create and reflect from anywhere in the world, across all your devices. Always in sync.',
        'delay': 200,
      },
    ];

    if (isColumn) {
      return features.asMap().entries.map((entry) {
        final index = entry.key;
        final feature = entry.value;
        return FadeInUp(
          duration: Duration(milliseconds: 800 + (index * 100)),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: _buildFeatureCard(feature, isMobile),
          ),
        );
      }).toList();
    }

    return features.asMap().entries.map((entry) {
      final index = entry.key;
      final feature = entry.value;
      return Expanded(
        child: FadeInUp(
          duration: Duration(milliseconds: 800 + (index * 100)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildFeatureCard(feature, isMobile),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildFeatureCard(Map<String, dynamic> feature, bool isMobile) {
    // Mendapatkan warna dengan opacity 0.1 menggunakan .withAlpha() yang lebih sederhana
    final Color color = feature['color'] as Color;

    // Cara 1: Menggunakan .withAlpha() untuk membuat warna dengan opacity 0.1
    final colorWithOpacity = color.withAlpha(26); // 26/255 ≈ 0.1 opacity

    // Cara 2: Atau menggunakan Color.fromRGBO dengan alpha yang sudah dihitung
    // final int red = (color.red * 255.0).round();
    // final int green = (color.green * 255.0).round();
    // final int blue = (color.blue * 255.0).round();
    // final colorWithOpacity = Color.fromRGBO(red, green, blue, 0.1);

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: colorWithOpacity,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(feature['icon'] as IconData, color: color, size: 40),
        ),
        const SizedBox(height: 24),
        Text(
          feature['title'],
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            feature['description'],
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Color(0xFF6B7280),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: isMobile ? double.infinity : 200,
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colorWithOpacity,
            boxShadow: [
              BoxShadow(
                color: color.withAlpha(30),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: Icon(feature['icon'] as IconData, color: color, size: 60),
          ),
        ),
      ],
    );
  }
}
