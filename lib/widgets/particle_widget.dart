import 'package:flutter/material.dart';
import 'package:colormatch/models/models.dart';

class ParticleWidget extends StatelessWidget {
  final Particle particle;
  const ParticleWidget({super.key, required this.particle});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: particle.life.clamp(0.0, 1.0),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: particle.color,
        ),
      ),
    );
  }
}
