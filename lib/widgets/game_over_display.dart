import 'package:flutter/material.dart';
import 'package:colormatch/utils/constants.dart';

class AnimatedScoreCounter extends StatefulWidget {
  final int targetScore;
  const AnimatedScoreCounter({super.key, required this.targetScore});
  @override
  State<AnimatedScoreCounter> createState() => _AnimatedScoreCounterState();
}

class _AnimatedScoreCounterState extends State<AnimatedScoreCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: (widget.targetScore * 15).clamp(400, 2500),
      ),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, _) {
        final displayed = (_animation.value * widget.targetScore).round();
        return Text(
          '$displayed',
          style: const TextStyle(
            color: Color(0xFFFFD740),
            fontSize: 48,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}

class GameOverDisplay extends StatelessWidget {
  final GameMode currentMode;
  final int score;
  final int challengeTarget;
  final bool isNewHighScore;
  final int highScore;
  final VoidCallback onPlayAgain;
  final VoidCallback onMainMenu;

  const GameOverDisplay({
    super.key,
    required this.currentMode,
    required this.score,
    required this.challengeTarget,
    required this.isNewHighScore,
    required this.highScore,
    required this.onPlayAgain,
    required this.onMainMenu,
  });

  @override
  Widget build(BuildContext context) {
    String titleText = currentMode == GameMode.challenge
        ? (score >= challengeTarget ? 'COMPLETED!' : 'GAME OVER')
        : 'GAME OVER';
    String targetText = currentMode == GameMode.challenge
        ? 'Target: $challengeTarget'
        : '';
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                Colors.amber.withValues(alpha: 0.3),
                Colors.amber.withValues(alpha: 0.1),
              ],
            ),
          ),
          child: Icon(
            currentMode == GameMode.challenge && score >= challengeTarget
                ? Icons.check_circle
                : Icons.emoji_events,
            size: 60,
            color: Colors.amber,
          ),
        ),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (b) => const LinearGradient(
            colors: [Color(0xFFFF9100), Color(0xFFFF9100)],
          ).createShader(b),
          child: Text(
            titleText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        if (targetText.isNotEmpty) ...[
          const SizedBox(height: 5),
          Text(
            targetText,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
        const SizedBox(height: 15),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFFFFD740).withValues(alpha: 0.3),
                const Color(0xFFFFD740).withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFFFD740).withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            children: [
              const Text(
                'SCORE',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  letterSpacing: 2,
                ),
              ),
              AnimatedScoreCounter(targetScore: score),
            ],
          ),
        ),
        if (isNewHighScore) ...[
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF69F0AE).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.celebration, color: Color(0xFF69F0AE), size: 20),
                SizedBox(width: 8),
                Text(
                  'NEW HIGH SCORE!',
                  style: TextStyle(
                    color: Color(0xFF69F0AE),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 25),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF9100), Color(0xFFFF6D00)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF9100).withValues(alpha: 0.5),
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: onPlayAgain,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.replay_rounded, color: Colors.white, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'PLAY AGAIN',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: ElevatedButton(
                onPressed: onMainMenu,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.home_rounded, color: Colors.white, size: 22),
                    SizedBox(width: 8),
                    Text(
                      'MAIN MENU',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
