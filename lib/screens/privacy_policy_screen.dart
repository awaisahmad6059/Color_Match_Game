import 'dart:ui';
import 'package:flutter/material.dart';
import 'beautify_helpers.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen>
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
              top: 80,
              right: 50,
              child: FloatingOrb(
                size: 60,
                color: primaryColor,
                top: 0,
                left: 0,
                duration: Duration(seconds: 4),
              ),
            ),
            const Positioned(
              top: 400,
              left: 20,
              child: FloatingOrb(
                size: 50,
                color: Color(0xFF4ECDC4),
                top: 0,
                left: 0,
                duration: Duration(seconds: 5),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  EnhancedAppBar(
                    title: 'Privacy Policy',
                    onBack: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            StaggeredAnimationItem(
                              index: 0,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      primaryColor.withValues(alpha: 0.2),
                                      primaryColor.withValues(alpha: 0.05),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: primaryColor.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 0.5, end: 1.0),
                                      duration: const Duration(
                                        milliseconds: 1200,
                                      ),
                                      curve: Curves.elasticOut,
                                      builder: (context, v, _) =>
                                          Transform.scale(
                                            scale: v,
                                            child: Icon(
                                              Icons.shield_rounded,
                                              color: primaryColor,
                                              size: 40,
                                            ),
                                          ),
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                      'Your Privacy Matters',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    const Text(
                                      'We are committed to protecting your personal data',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 13,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            StaggeredAnimationItem(
                              index: 1,
                              child: _buildSection(
                                'Data Collection',
                                'We do not collect any personal information. This game is completely offline.',
                                Icons.storage_rounded,
                                primaryColor,
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 2,
                              child: _buildSection(
                                'Location Services',
                                'We do not use or collect any location data.',
                                Icons.location_off_rounded,
                                const Color(0xFFFF6B6B),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 3,
                              child: _buildSection(
                                'AdMob',
                                'This game does not contain any advertisements.',
                                Icons.not_interested_rounded,
                                const Color(0xFFFFD700),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 4,
                              child: _buildSection(
                                'Children\'s Privacy',
                                'This game is suitable for all ages.',
                                Icons.child_care_rounded,
                                const Color(0xFF69F0AE),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 5,
                              child: _buildSection(
                                'Third-Party Services',
                                'We do not share any data with third parties.',
                                Icons.link_off_rounded,
                                const Color(0xFF00CED1),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 6,
                              child: _buildSection(
                                'Changes to Policy',
                                'We may update this privacy policy from time to time.',
                                Icons.update_rounded,
                                const Color(0xFF4ECDC4),
                              ),
                            ),
                            const SizedBox(height: 20),
                            StaggeredAnimationItem(
                              index: 7,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white.withValues(alpha: 0.05),
                                      Colors.white.withValues(alpha: 0.02),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Text(
                                  'Last updated: January 2024',
                                  style: TextStyle(
                                    color: Colors.white38,
                                    fontSize: 12,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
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

  Widget _buildSection(
    String title,
    String content,
    IconData icon,
    Color color,
  ) {
    return GlassCard(
      borderColor: color,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
