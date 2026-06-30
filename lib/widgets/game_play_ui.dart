import 'package:flutter/material.dart';
import 'package:colormatch/utils/constants.dart';
import 'package:colormatch/widgets/selection_grid.dart';

class ColorMatchIntroScreen extends StatelessWidget {
  final AnimationController pulseController;
  final void Function(GameMode mode, Difficulty difficulty) onStartGame;

  const ColorMatchIntroScreen({
    super.key,
    required this.pulseController,
    required this.onStartGame,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedBuilder(
          animation: pulseController,
          builder: (context, _) => Transform.scale(
            scale: 1.0 + pulseController.value * 0.1,
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF9100).withValues(alpha: 0.3),
                    const Color(0xFFFF9100).withValues(alpha: 0.1),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF9100).withValues(alpha: 0.4),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const Icon(
                Icons.palette,
                size: 80,
                color: Color(0xFFFF9100),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (b) => const LinearGradient(
            colors: [Color(0xFFFF9100), Color(0xFFFF9100)],
          ).createShader(b),
          child: const Text(
            'COLOR MATCH',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Match the COLOR NAME, not the text color!',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ),
        const SizedBox(height: 30),
        SelectionGrid(onStartGame: onStartGame),
      ],
    );
  }
}

class GameColorDisplay extends StatelessWidget {
  final Color displayColor;
  final String displayText;
  final AnimationController colorTransitionController;
  final AnimationController bounceController;
  final IconData? displayIcon;

  const GameColorDisplay({
    super.key,
    required this.displayColor,
    required this.displayText,
    required this.colorTransitionController,
    required this.bounceController,
    this.displayIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: colorTransitionController,
      builder: (context, _) => AnimatedBuilder(
        animation: bounceController,
        builder: (context, _) => Transform.scale(
          scale: 1.0 + bounceController.value * 0.1,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: displayColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: displayColor.withValues(alpha: 0.6),
                  blurRadius: 40,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (displayIcon != null)
                    Icon(displayIcon, size: 60, color: Colors.white),
                  if (displayIcon != null) const SizedBox(height: 8),
                  Text(
                    displayText,
                    style: TextStyle(
                      fontSize: displayIcon != null ? 20 : 28,
                      fontWeight: FontWeight.bold,
                      color: displayColor.computeLuminance() > 0.5
                          ? Colors.black54
                          : Colors.white54,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OptionsGrid extends StatelessWidget {
  final List<String> options;
  final void Function(int) onAnswer;
  final AnimationController pulseController;
  final List<IconData?>? optionsIcons;
  final List<Color?>? optionColors;

  const OptionsGrid({
    super.key,
    required this.options,
    required this.onAnswer,
    required this.pulseController,
    this.optionsIcons,
    this.optionColors,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        alignment: WrapAlignment.center,
        children: options
            .asMap()
            .entries
                .map((e) => GameOptionButton(
                      key: ValueKey('opt_${e.key}_${e.value}'),
                      index: e.key,
                      text: e.value,
                      onTap: () => onAnswer(e.key),
                      pulseController: pulseController,
                      icon: (optionsIcons != null && e.key < optionsIcons!.length) ? optionsIcons![e.key] : null,
                      optionColor: (optionColors != null && e.key < optionColors!.length) ? optionColors![e.key] : null,
                    ))
            .toList(),
      ),
    );
  }
}

class GameOptionButton extends StatefulWidget {
  final int index;
  final String text;
  final VoidCallback onTap;
  final AnimationController pulseController;
  final IconData? icon;
  final Color? optionColor;

  const GameOptionButton({
    super.key,
    required this.index,
    required this.text,
    required this.onTap,
    required this.pulseController,
    this.icon,
    this.optionColor,
  });

  @override
  State<GameOptionButton> createState() => _GameOptionButtonState();
}

class _GameOptionButtonState extends State<GameOptionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    Color bgColor = widget.optionColor ?? GameConstants.colorMap[widget.text] ?? Colors.grey;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedScale(
          scale: _pressed ? 0.93 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: AnimatedBuilder(
            animation: widget.pulseController,
            builder: (context, _) => Container(
              width: 130,
              height: 55,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [bgColor, bgColor.withValues(alpha: 0.8)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: bgColor.withValues(alpha: 0.4),
                    blurRadius: 10 + widget.pulseController.value * 5,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, size: 20, color: Colors.white),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      widget.text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
