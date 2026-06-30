import 'package:flutter/material.dart';
import 'package:colormatch/utils/constants.dart';

class GameHeader extends StatelessWidget {
  final GameMode currentMode;
  final int score;
  final int timeLeft;
  final bool timerWarning;
  final int lives;
  final int highScore;
  final int highScoreTimeAttack;
  final int highScoreChallenge;

  const GameHeader({
    super.key,
    required this.currentMode,
    required this.score,
    required this.timeLeft,
    required this.timerWarning,
    required this.lives,
    required this.highScore,
    required this.highScoreTimeAttack,
    required this.highScoreChallenge,
  });

  int _getHighScore() {
    if (currentMode == GameMode.classic) return highScore;
    if (currentMode == GameMode.timeAttack) return highScoreTimeAttack;
    return highScoreChallenge;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          if (currentMode == GameMode.classic) _buildLivesBox(),

          _buildStatBox('SCORE', score.toString(), const Color(0xFFFFD740)),

          _buildStatBox(
            'TIME',
            timeLeft.toString(),
            timerWarning ? Colors.redAccent : const Color(0xFF00BCD4),
          ),

          _buildStatBox(
            'BEST',
            _getHighScore().toString(),
            const Color(0xFF69F0AE),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.1)],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 7,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLivesBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.red.withValues(alpha: 0.2),
            Colors.red.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          3,
          (i) => Icon(
            i < lives ? Icons.favorite : Icons.favorite_border,
            color: Colors.redAccent,
            size: 16,
          ),
        ),
      ),
    );
  }
}
