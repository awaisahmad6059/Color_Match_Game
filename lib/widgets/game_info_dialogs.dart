import 'package:flutter/material.dart';
import 'package:colormatch/utils/constants.dart';
import 'package:colormatch/models/models.dart';

class AchievementsDialog extends StatelessWidget {
  final Map<String, Achievement> achievements;
  final Set<String> unlockedAchievements;

  const AchievementsDialog({
    super.key,
    required this.achievements,
    required this.unlockedAchievements,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      title: const Row(
        children: [
          Icon(Icons.emoji_events, color: Color(0xFFFFD740)),
          SizedBox(width: 10),
          Text('Achievements', style: TextStyle(color: Colors.white)),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: achievements.length,
          itemBuilder: (context, index) {
            final entry = achievements.entries.elementAt(index);
            final unlocked = unlockedAchievements.contains(entry.key);
            return ListTile(
              leading: Icon(
                entry.value.icon,
                color: unlocked ? Colors.amber : Colors.grey,
              ),
              title: Text(
                entry.value.name,
                style: TextStyle(
                  color: unlocked ? Colors.white : Colors.grey,
                ),
              ),
              subtitle: Text(
                entry.value.description,
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              trailing: unlocked
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.lock, color: Colors.grey),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class StatisticsDialog extends StatelessWidget {
  final int highScore;
  final int highScoreTimeAttack;
  final int highScoreChallenge;
  final int totalGames;
  final int totalMatches;
  final int maxCombo;

  const StatisticsDialog({
    super.key,
    required this.highScore,
    required this.highScoreTimeAttack,
    required this.highScoreChallenge,
    required this.totalGames,
    required this.totalMatches,
    required this.maxCombo,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      title: const Row(
        children: [
          Icon(Icons.bar_chart, color: Color(0xFF69F0AE)),
          SizedBox(width: 10),
          Text('Statistics', style: TextStyle(color: Colors.white)),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _statRow('Classic High Score', highScore.toString()),
          _statRow('Time Attack High Score', highScoreTimeAttack.toString()),
          _statRow('Challenge High Score', highScoreChallenge.toString()),
          _statRow('Total Games Played', totalGames.toString()),
          _statRow('Total Matches', totalMatches.toString()),
          _statRow('Max Combo', maxCombo.toString()),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

void showDifficultyDialog(
  BuildContext context, {
  required Difficulty currentDifficulty,
  required void Function(Difficulty) onSelect,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      title: const Text(
        'Select Difficulty',
        style: TextStyle(color: Colors.white),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _difficultyButton(
            context,
            'Easy',
            '3 colors',
            Difficulty.easy,
            currentDifficulty,
            Colors.green,
            onSelect,
          ),
          _difficultyButton(
            context,
            'Medium',
            '4 colors',
            Difficulty.medium,
            currentDifficulty,
            Colors.orange,
            onSelect,
          ),
          _difficultyButton(
            context,
            'Hard',
            '5 colors',
            Difficulty.hard,
            currentDifficulty,
            Colors.red,
            onSelect,
          ),
        ],
      ),
    ),
  );
}

Widget _difficultyButton(
  BuildContext context,
  String label,
  String sub,
  Difficulty diff,
  Difficulty currentDifficulty,
  Color color,
  void Function(Difficulty) onSelect,
) {
  final selected = currentDifficulty == diff;
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 5),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.pop(context);
          onSelect(diff);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: selected ? 0.4 : 0.2),
                color.withValues(alpha: selected ? 0.2 : 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withValues(alpha: selected ? 0.8 : 0.3),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.circle, color: color, size: 20),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    sub,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              if (selected)
                const Icon(Icons.check_circle, color: Colors.white),
            ],
          ),
        ),
      ),
    ),
  );
}

void showGameModeDialog(
  BuildContext context, {
  required void Function() onClassicTap,
  required void Function() onTimeAttackTap,
  required void Function() onChallengeTap,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      title: const Text('Game Mode', style: TextStyle(color: Colors.white)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _modeButton(
            context,
            'Classic',
            '30 seconds, 3 lives',
            Icons.favorite,
            const Color(0xFFFF5252),
            onClassicTap,
          ),
          _modeButton(
            context,
            'Time Attack',
            '60 seconds, score as much as possible',
            Icons.timer,
            const Color(0xFF448AFF),
            onTimeAttackTap,
          ),
          _modeButton(
            context,
            'Challenge',
            'Reach target score in limited time',
            Icons.military_tech,
            const Color(0xFFFFD740),
            onChallengeTap,
          ),
        ],
      ),
    ),
  );
}

Widget _modeButton(
  BuildContext context,
  String label,
  String sub,
  IconData icon,
  Color color,
  VoidCallback onTap,
) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 5),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.2),
                color.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 30, color: color),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      sub,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: color, size: 20),
            ],
          ),
        ),
      ),
    ),
  );
}
