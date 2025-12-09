import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../features/persona/data/models/persona_model.dart';

/// Card widget for displaying persona summary.
class PersonaCard extends StatelessWidget {
  final PersonaModel persona;
  final VoidCallback onTap;

  const PersonaCard({
    required this.persona,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              _ArcanaIcon(arcana: persona.arcana),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      persona.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      persona.arcana,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.arcanaColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _LevelBadge(level: persona.level),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArcanaIcon extends StatelessWidget {
  final String arcana;

  const _ArcanaIcon({required this.arcana});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: <Color>[AppTheme.arcanaColor, AppTheme.secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          arcana.isNotEmpty ? arcana[0].toUpperCase() : '?',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _LevelBadge extends StatelessWidget {
  final int level;

  const _LevelBadge({required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.secondaryLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.secondaryBorder),
      ),
      child: Text(
        'Lv. $level',
        style: const TextStyle(
          color: AppTheme.secondaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}
