import 'package:flutter/material.dart';

enum GameMode { classic, timeAttack, challenge }

enum Difficulty { easy, medium, hard }

class GameConstants {
  static const Map<String, Color> colorMap = {
    'RED': Color(0xFFFF5252),
    'BLUE': Color(0xFF448AFF),
    'GREEN': Color(0xFF69F0AE),
    'YELLOW': Color(0xFFFFD740),
    'PURPLE': Color(0xFFE040FB),
    'ORANGE': Color(0xFFFF9100),
    'PINK': Color(0xFFFF4081),
    'BROWN': Color(0xFF8D6E63),
    'APPLE': Color(0xFFFF5252),
    'LEMON': Color(0xFFFFD740),
    'CARROT': Color(0xFFFF9100),
    'PEPPER': Color(0xFF69F0AE),
    'LEAF': Color(0xFF448AFF),
    'EGG': Color(0xFFE040FB),
  };

  static const Map<Difficulty, List<String>> difficultyColors = {
    Difficulty.easy: ['RED', 'BLUE', 'GREEN'],
    Difficulty.medium: ['RED', 'BLUE', 'GREEN', 'YELLOW'],
    Difficulty.hard: ['RED', 'BLUE', 'GREEN', 'YELLOW', 'PURPLE'],
  };
}
