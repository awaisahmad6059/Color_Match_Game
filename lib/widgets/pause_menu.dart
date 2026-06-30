import 'package:flutter/material.dart';
import 'package:colormatch/widgets/game_dialogs.dart';

void showPauseMenu(
  BuildContext context, {
  required VoidCallback onResume,
  required VoidCallback onRestart,
  required VoidCallback onMainMenu,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => PauseDialog(
      onResume: () {
        Navigator.pop(ctx);
        onResume();
      },
      onRestart: () {
        Navigator.pop(ctx);
        onRestart();
      },
      onMainMenu: () {
        Navigator.pop(ctx);
        onMainMenu();
      },
    ),
  );
}
