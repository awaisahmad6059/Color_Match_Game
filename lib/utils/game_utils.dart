import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FruitEntry {
  final IconData icon;
  final String name;
  final Color color;
  const FruitEntry({
    required this.icon,
    required this.name,
    required this.color,
  });
}

const List<FruitEntry> kFruits = [
  FruitEntry(icon: FontAwesomeIcons.appleWhole, name: 'APPLE', color: Color(0xFFFF5252)),
  FruitEntry(icon: FontAwesomeIcons.lemon, name: 'LEMON', color: Color(0xFFFFD740)),
  FruitEntry(icon: FontAwesomeIcons.carrot, name: 'CARROT', color: Color(0xFFFF9100)),
  FruitEntry(icon: FontAwesomeIcons.pepperHot, name: 'PEPPER', color: Color(0xFF69F0AE)),
  FruitEntry(icon: FontAwesomeIcons.seedling, name: 'LEAF', color: Color(0xFF448AFF)),
  FruitEntry(icon: FontAwesomeIcons.egg, name: 'EGG', color: Color(0xFFE040FB)),
];
