import 'package:flutter/material.dart';
import 'package:colormatch/widgets/game_dialogs.dart';

void showGameMenu(
  BuildContext context, {
  VoidCallback? onAchievementsTap,
  VoidCallback? onStatisticsTap,
  VoidCallback? onHowToPlayTap,
  VoidCallback? onAboutUsTap,
  VoidCallback? onPrivacyPolicyTap,
  VoidCallback? onContactUsTap,
}) {
  showMenuSheet(
    context,
    onAchievementsTap: () {
      Navigator.pop(context);
      onAchievementsTap?.call();
    },
    onStatisticsTap: () {
      Navigator.pop(context);
      onStatisticsTap?.call();
    },
    onHowToPlayTap: () {
      Navigator.pop(context);
      onHowToPlayTap?.call();
    },
    onAboutUsTap: () {
      Navigator.pop(context);
      onAboutUsTap?.call();
    },
    onPrivacyPolicyTap: () {
      Navigator.pop(context);
      onPrivacyPolicyTap?.call();
    },
    onContactUsTap: () {
      Navigator.pop(context);
      onContactUsTap?.call();
    },
  );
}
