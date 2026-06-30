import 'dart:ui';
import 'package:flutter/material.dart';
import 'beautify_helpers.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen>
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
              top: 150,
              left: 40,
              child: FloatingOrb(
                size: 70,
                color: primaryColor,
                top: 0,
                left: 0,
                duration: Duration(seconds: 4),
              ),
            ),
            const Positioned(
              top: 350,
              right: 30,
              child: FloatingOrb(
                size: 45,
                color: Color(0xFF69F0AE),
                top: 0,
                left: 0,
                duration: Duration(seconds: 5),
              ),
            ),
            const Positioned(
              bottom: 150,
              left: 50,
              child: FloatingOrb(
                size: 55,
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
                    title: 'Contact Us',
                    onBack: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 1000),
                              curve: Curves.elasticOut,
                              builder: (context, v, _) => Transform.scale(
                                scale: v,
                                child: Container(
                                  padding: const EdgeInsets.all(25),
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
                                    Icons.contact_mail_rounded,
                                    size: 60,
                                    color: primaryColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            const Text(
                              'We\'d love to hear from you!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'If you have any questions, feedback, or suggestions, please reach out to us.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.6),
                                fontSize: 15,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 35),
                            StaggeredAnimationItem(
                              index: 0,
                              child: _buildContactCard(
                                Icons.email_rounded,
                                'Email',
                                'owner@hatifwelfaresociety.help',
                                primaryColor,
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 1,
                              child: _buildContactCard(
                                Icons.language_rounded,
                                'Website',
                                'hatifwelfaresociety.help',
                                const Color(0xFFFFD700),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 2,
                              child: _buildContactCard(
                                Icons.person_rounded,
                                'Developer',
                                'uzma perveen',
                                const Color(0xFFFF6B6B),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 3,
                              child: _buildContactCard(
                                Icons.business_rounded,
                                'Company',
                                'HATIF WELFARE SOCIETY',
                                const Color(0xFF9C27B0),
                              ),
                            ),
                            StaggeredAnimationItem(
                              index: 4,
                              child: _buildContactCard(
                                Icons.schedule_rounded,
                                'Response Time',
                                '24/7 Support Available',
                                const Color(0xFF00CED1),
                              ),
                            ),
                            const SizedBox(height: 30),
                            StaggeredAnimationItem(
                              index: 4,
                              child: GlassCard(
                                borderColor: const Color(0xFF69F0AE),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFF69F0AE,
                                        ).withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: const Icon(
                                        Icons.calendar_today_rounded,
                                        color: Color(0xFF69F0AE),
                                        size: 26,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'We\'re Here to Help',
                                            style: TextStyle(
                                              color: Color(0xFF69F0AE),
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            'Feel free to contact us anytime. We typically respond within 24 hours.',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 13,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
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

  Widget _buildContactCard(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return GlassCard(
      borderColor: color,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
