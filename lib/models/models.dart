import 'package:flutter/material.dart';

class Particle {
  double x, y, vx, vy;
  Color color;
  double life;
  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.color,
    required this.life,
  });
}

class Achievement {
  final String name;
  final String description;
  final IconData icon;
  final int id;
  Achievement(this.name, this.description, this.icon, this.id);
}
