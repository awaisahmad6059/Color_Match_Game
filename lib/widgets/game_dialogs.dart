import 'package:flutter/material.dart';

class PauseDialog extends StatelessWidget {
  final VoidCallback onResume;
  final VoidCallback onRestart;
  final VoidCallback onMainMenu;

  const PauseDialog({
    super.key,
    required this.onResume,
    required this.onRestart,
    required this.onMainMenu,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: const Color(0xFFFF9100).withValues(alpha: 0.3),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.pause_circle_filled, color: Color(0xFFFF9100), size: 60),
          const SizedBox(height: 16),
          const Text(
            'PAUSED',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 24),
          _pauseButton(
            Icons.play_arrow_rounded,
            'Resume',
            const Color(0xFF69F0AE),
            onResume,
          ),
          const SizedBox(height: 12),
          _pauseButton(
            Icons.replay_rounded,
            'Restart',
            const Color(0xFFFFD740),
            onRestart,
          ),
          const SizedBox(height: 12),
          _pauseButton(
            Icons.home_rounded,
            'Main Menu',
            const Color(0xFF448AFF),
            onMainMenu,
          ),
        ],
      ),
    );
  }

  Widget _pauseButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.05)],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showMenuSheet(BuildContext context,
    {VoidCallback? onAchievementsTap,
    VoidCallback? onStatisticsTap,
    VoidCallback? onHowToPlayTap,
    VoidCallback? onAboutUsTap,
    VoidCallback? onPrivacyPolicyTap,
    VoidCallback? onContactUsTap}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9100).withValues(alpha: 0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 15),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFFFF9100), Color(0xFF8C4900)],
                ),
              ),
              child: const Icon(Icons.palette, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              'Color Match',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 30),
            _buildMenuItem(
              context,
              Icons.emoji_events,
              'Achievements',
              const Color(0xFFFFD740),
              onAchievementsTap,
            ),
            _buildMenuItem(
              context,
              Icons.bar_chart,
              'Statistics',
              const Color(0xFF69F0AE),
              onStatisticsTap,
            ),
            const SizedBox(height: 10),
            _buildMenuItem(
              context,
              Icons.help_outline,
              'How to Play',
              const Color(0xFF69F0AE),
              onHowToPlayTap,
            ),
            const SizedBox(height: 10),
            _buildMenuItem(
              context,
              Icons.info_outline,
              'About US',
              const Color(0xFF448AFF),
              onAboutUsTap,
            ),
            const SizedBox(height: 10),
            _buildMenuItem(
              context,
              Icons.privacy_tip_outlined,
              'Privacy Policy',
              const Color(0xFF69F0AE),
              onPrivacyPolicyTap,
            ),
            const SizedBox(height: 10),
            _buildMenuItem(
              context,
              Icons.email_outlined,
              'Contact Us',
              const Color(0xFFFF6B6B),
              onContactUsTap,
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    ),
  );
}

Widget _buildMenuItem(
  BuildContext context,
  IconData icon,
  String title,
  Color color,
  VoidCallback? onTap,
) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.05)],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: color.withValues(alpha: 0.3)),
    ),
    child: ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 24),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.9),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: color.withValues(alpha: 0.5),
        size: 18,
      ),
      onTap: onTap,
    ),
  );
}
