import 'dart:ui';
import 'package:flutter/material.dart';
import 'beautify_helpers.dart';

class HowToPlayScreen extends StatefulWidget {
  const HowToPlayScreen({super.key});

  @override
  State<HowToPlayScreen> createState() => _HowToPlayScreenState();
}

class _HowToPlayScreenState extends State<HowToPlayScreen>
    with TickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  static const Color primaryColor = Color(0xFFE91E63);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0F0F23), Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: Stack(
          children: [
            const ParticleSystem(particleCount: 25, color: primaryColor),
            const Positioned(
              top: 120,
              left: 30,
              child: FloatingOrb(
                size: 55,
                color: primaryColor,
                top: 0,
                left: 0,
                duration: Duration(seconds: 4),
              ),
            ),
            const Positioned(
              top: 280,
              right: 40,
              child: FloatingOrb(
                size: 45,
                color: Color(0xFF69F0AE),
                top: 0,
                left: 0,
                duration: Duration(seconds: 5),
              ),
            ),
            const Positioned(
              bottom: 250,
              left: 20,
              child: FloatingOrb(
                size: 60,
                color: Color(0xFFFFD740),
                top: 0,
                left: 0,
                duration: Duration(seconds: 3),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  EnhancedAppBar(
                    title: 'How to Play',
                    onBack: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 1000),
                              curve: Curves.elasticOut,
                              builder: (context, v, _) => Transform.scale(
                                scale: v,
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                      colors: [
                                        primaryColor.withValues(alpha: 0.3),
                                        primaryColor.withValues(alpha: 0.1),
                                      ],
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: primaryColor.withValues(
                                          alpha: 0.3,
                                        ),
                                        blurRadius: 30,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.help_outline_rounded,
                                    size: 50,
                                    color: primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            StaggeredAnimationItem(
                              index: 0,
                              child: _buildStep(
                                1,
                                Icons.play_arrow_rounded,
                                'Start Game',
                                'Tap the "Start Game" button to begin!',
                                const Color(0xFF69F0AE),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 1,
                              child: _buildStep(
                                2,
                                Icons.palette_rounded,
                                'View Color',
                                'Look at the colored box - it shows a color!',
                                const Color(0xFF4ECDC4),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 2,
                              child: _buildStep(
                                3,
                                Icons.text_fields_rounded,
                                'Read the Word',
                                'The word inside tells you which color to pick.',
                                const Color(0xFFFFD700),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 3,
                              child: _buildStep(
                                4,
                                Icons.touch_app_rounded,
                                'Choose Answer',
                                'Tap the correct color name from the options.',
                                const Color(0xFF00CED1),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 4,
                              child: _buildStep(
                                5,
                                Icons.timer_rounded,
                                'Beat the Timer',
                                'You have 30 seconds. Answer as fast as you can!',
                                const Color(0xFFFF6B6B),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 5,
                              child: _buildStep(
                                6,
                                Icons.favorite_rounded,
                                'Lives',
                                'You have 3 lives. Wrong answers cost lives!',
                                const Color(0xFFFF6B6B),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 6,
                              child: _buildStep(
                                7,
                                Icons.emoji_events_rounded,
                                'High Score',
                                'Try to beat your high score every time!',
                                const Color(0xFFFFD740),
                              ),
                            ),
                            const SizedBox(height: 25),
                            StaggeredAnimationItem(
                              index: 7,
                              child: GlassCard(
                                borderColor: primaryColor,
                                child: Column(
                                  children: [
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 0.8, end: 1.1),
                                      duration: const Duration(
                                        milliseconds: 800,
                                      ),
                                      curve: Curves.easeInOut,
                                      builder: (context, v, _) =>
                                          Transform.scale(
                                            scale: v,
                                            child: Icon(
                                              Icons.lightbulb_outline,
                                              color: primaryColor,
                                              size: 30,
                                            ),
                                          ),
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                      'Pro Tip',
                                      style: TextStyle(
                                        color: primaryColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    const Text(
                                      'Focus on the word meaning, not the color of the text!',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                        height: 1.4,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(
    int number,
    IconData icon,
    String title,
    String description,
    Color color,
  ) {
    return GlassCard(
      borderColor: color,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withValues(alpha: 0.7)],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 10),
              ],
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: color, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: TextStyle(
                        color: color,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
