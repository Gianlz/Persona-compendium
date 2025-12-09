import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../data/models/persona_model.dart';
import '../controllers/persona_controller.dart';

/// Bottom sheet view displaying persona details.
class PersonaDetailView extends GetView<PersonaController> {
  const PersonaDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final PersonaModel? persona = controller.selectedPersona.value;
      if (persona == null) {
        return const SizedBox.shrink();
      }

      return DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (BuildContext context, ScrollController scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: AppTheme.surfaceColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                const _DragHandle(),
                const SizedBox(height: 20),
                _Header(persona: persona),
                const SizedBox(height: 28),
                _StatsSection(persona: persona),
                const SizedBox(height: 24),
                _AffinitiesSection(persona: persona),
                if (persona.description != null) ...<Widget>[
                  const SizedBox(height: 24),
                  _DescriptionSection(description: persona.description!),
                ],
              ],
            ),
          );
        },
      );
    });
  }
}

class _DragHandle extends StatelessWidget {
  const _DragHandle();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 48,
        height: 5,
        decoration: BoxDecoration(
          color: AppTheme.dragHandleColor,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final PersonaModel persona;

  const _Header({required this.persona});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: <Color>[AppTheme.arcanaColor, AppTheme.secondaryColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: AppTheme.shadowColor,
                blurRadius: 20,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Text(
              persona.name.isNotEmpty ? persona.name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          persona.name,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _InfoChip(
              label: persona.arcana,
              bgColor: AppTheme.arcanaLight,
              borderColor: AppTheme.arcanaColor,
              textColor: AppTheme.arcanaColor,
            ),
            const SizedBox(width: 12),
            _InfoChip(
              label: 'Level ${persona.level}',
              bgColor: AppTheme.secondaryLight,
              borderColor: AppTheme.secondaryBorder,
              textColor: AppTheme.secondaryColor,
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color borderColor;
  final Color textColor;

  const _InfoChip({
    required this.label,
    required this.bgColor,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  final PersonaModel persona;

  const _StatsSection({required this.persona});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _SectionTitle(title: 'Stats'),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: persona.stats.entries.map((MapEntry<String, int> entry) {
            return _StatItem(name: entry.key, value: entry.value);
          }).toList(),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String name;
  final int value;

  const _StatItem({required this.name, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.secondaryBorder),
          ),
          child: Center(
            child: Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppTheme.accentColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _AffinitiesSection extends StatelessWidget {
  final PersonaModel persona;

  const _AffinitiesSection({required this.persona});

  @override
  Widget build(BuildContext context) {
    final bool hasAffinities = persona.weak.isNotEmpty ||
        persona.resists.isNotEmpty ||
        persona.nullifies.isNotEmpty ||
        persona.absorbs.isNotEmpty ||
        persona.reflects.isNotEmpty;

    if (!hasAffinities) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _SectionTitle(title: 'Affinities'),
        const SizedBox(height: 16),
        if (persona.weak.isNotEmpty)
          _AffinityRow(
            label: 'Weak',
            items: persona.weak,
            textColor: AppTheme.errorColor,
            bgColor: AppTheme.errorLight,
          ),
        if (persona.resists.isNotEmpty)
          _AffinityRow(
            label: 'Resist',
            items: persona.resists,
            textColor: Colors.orange,
            bgColor: const Color(0xFF3D2A1A),
          ),
        if (persona.nullifies.isNotEmpty)
          _AffinityRow(
            label: 'Null',
            items: persona.nullifies,
            textColor: AppTheme.textSecondary,
            bgColor: AppTheme.cardColor,
          ),
        if (persona.absorbs.isNotEmpty)
          _AffinityRow(
            label: 'Absorb',
            items: persona.absorbs,
            textColor: AppTheme.secondaryColor,
            bgColor: AppTheme.secondaryLight,
          ),
        if (persona.reflects.isNotEmpty)
          _AffinityRow(
            label: 'Reflect',
            items: persona.reflects,
            textColor: AppTheme.arcanaColor,
            bgColor: AppTheme.arcanaLight,
          ),
      ],
    );
  }
}

class _AffinityRow extends StatelessWidget {
  final String label;
  final List<String> items;
  final Color textColor;
  final Color bgColor;

  const _AffinityRow({
    required this.label,
    required this.items,
    required this.textColor,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: items.map((String item) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _DescriptionSection extends StatelessWidget {
  final String description;

  const _DescriptionSection({required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _SectionTitle(title: 'Description'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            description,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: AppTheme.secondaryColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
