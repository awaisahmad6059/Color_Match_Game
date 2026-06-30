import 'package:flutter/material.dart';
import 'package:colormatch/utils/constants.dart';

class SelectionGrid extends StatefulWidget {
  final GameMode initialMode;
  final Difficulty initialDifficulty;
  final void Function(GameMode mode, Difficulty difficulty) onStartGame;

  const SelectionGrid({
    super.key,
    this.initialMode = GameMode.classic,
    this.initialDifficulty = Difficulty.easy,
    required this.onStartGame,
  });

  @override
  State<SelectionGrid> createState() => _SelectionGridState();
}

class _SelectionGridState extends State<SelectionGrid> {
  late GameMode _selectedMode;
  late Difficulty _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _selectedMode = widget.initialMode;
    _selectedDifficulty = widget.initialDifficulty;
  }

  static const _modes = [GameMode.classic, GameMode.timeAttack];

  Color _modeColor(GameMode mode) {
    switch (mode) {
      case GameMode.classic:
        return const Color(0xFFFF5252);
      case GameMode.timeAttack:
        return const Color(0xFF448AFF);
      case GameMode.challenge:
        return const Color(0xFFFFD740);
    }
  }

  Color _difficultyColor(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return const Color(0xFF69F0AE);
      case Difficulty.medium:
        return const Color(0xFFFF9100);
      case Difficulty.hard:
        return const Color(0xFFFF5252);
    }
  }

  String _modeLabel(GameMode mode) {
    switch (mode) {
      case GameMode.classic:
        return 'CLASSIC';
      case GameMode.timeAttack:
        return 'TIME ATTACK';
      case GameMode.challenge:
        return 'CHALLENGE';
    }
  }

  String _difficultyLabel(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 'EASY';
      case Difficulty.medium:
        return 'MEDIUM';
      case Difficulty.hard:
        return 'HARD';
    }
  }

  void _onModeTap(GameMode mode) {
    setState(() => _selectedMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSectionLabel('GAME MODE'),
        const SizedBox(height: 10),
        _buildModeRow(),
        const SizedBox(height: 20),
        _buildSectionLabel('DIFFICULTY'),
        const SizedBox(height: 10),
        _buildDifficultyRow(),
        const SizedBox(height: 24),
        _buildPlayButton(),
      ],
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.5),
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 2,
      ),
    );
  }

  Widget _buildModeRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _modes.map((mode) {
        final selected = _selectedMode == mode;
        final color = _modeColor(mode);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: GestureDetector(
            onTap: () => _onModeTap(mode),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: selected
                    ? LinearGradient(
                        colors: [
                          color.withValues(alpha: 0.35),
                          color.withValues(alpha: 0.15),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0.06),
                          Colors.white.withValues(alpha: 0.02),
                        ],
                      ),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: selected
                      ? color.withValues(alpha: 0.6)
                      : Colors.white.withValues(alpha: 0.1),
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Text(
                _modeLabel(mode),
                style: TextStyle(
                  color: selected ? color : Colors.white.withValues(alpha: 0.6),
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDifficultyRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: Difficulty.values.map((d) {
        final selected = _selectedDifficulty == d;
        final color = _difficultyColor(d);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: () => setState(() => _selectedDifficulty = d),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                gradient: selected
                    ? LinearGradient(
                        colors: [
                          color.withValues(alpha: 0.35),
                          color.withValues(alpha: 0.15),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Colors.white.withValues(alpha: 0.06),
                          Colors.white.withValues(alpha: 0.02),
                        ],
                      ),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: selected
                      ? color.withValues(alpha: 0.6)
                      : Colors.white.withValues(alpha: 0.1),
                  width: selected ? 1.5 : 1,
                ),
              ),
              child: Text(
                _difficultyLabel(d),
                style: TextStyle(
                  color: selected ? color : Colors.white.withValues(alpha: 0.6),
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: () => widget.onStartGame(_selectedMode, _selectedDifficulty),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 40),
        padding: const EdgeInsets.symmetric(vertical: 16),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF9100), Color(0xFFFF6D00)],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF9100).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Text(
          'PLAY',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
