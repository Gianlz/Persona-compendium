import 'package:flutter_test/flutter_test.dart';
import 'package:persona3_compendium/features/persona/data/models/persona_model.dart';

void main() {
  group('PersonaModel', () {
    test('should create PersonaModel from JSON', () {
      final Map<String, Object?> json = <String, Object?>{
        'id': 1,
        'name': 'Orpheus',
        'arcana': 'Fool',
        'level': 1,
        'strength': 3,
        'magic': 1,
        'endurance': 2,
        'agility': 3,
        'luck': 1,
        'weak': <String>['Electric', 'Dark'],
        'resists': <String>['Fire'],
        'reflects': <String>[],
        'absorbs': <String>[],
        'nullifies': <String>[],
        'description': 'The master of strings',
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.id, 1);
      expect(persona.name, 'Orpheus');
      expect(persona.arcana, 'Fool');
      expect(persona.level, 1);
      expect(persona.strength, 3);
      expect(persona.magic, 1);
      expect(persona.weak.length, 2);
      expect(persona.resists.contains('Fire'), isTrue);
      expect(persona.description, 'The master of strings');
    });

    test('should convert PersonaModel to JSON', () {
      const PersonaModel persona = PersonaModel(
        id: 2,
        name: 'Thanatos',
        arcana: 'Death',
        level: 64,
        strength: 44,
        magic: 49,
        endurance: 43,
        agility: 38,
        luck: 33,
        weak: <String>['Light'],
        description: 'God of death',
      );

      final Map<String, Object?> json = persona.toJson();

      expect(json['id'], 2);
      expect(json['name'], 'Thanatos');
      expect(json['arcana'], 'Death');
      expect(json['level'], 64);
      expect(json['strength'], 44);
    });

    test('should handle missing fields gracefully', () {
      final Map<String, Object?> json = <String, Object?>{
        'name': 'Pixie',
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.id, 0);
      expect(persona.name, 'Pixie');
      expect(persona.arcana, '');
      expect(persona.level, 0);
      expect(persona.strength, 0);
      expect(persona.weak, isEmpty);
      expect(persona.description, isNull);
    });

    test('copyWith should create new instance with updated values', () {
      const PersonaModel original = PersonaModel(
        id: 1,
        name: 'Orpheus',
        arcana: 'Fool',
        level: 1,
      );

      final PersonaModel updated =
          original.copyWith(level: 10, name: 'Orpheus Telos');

      expect(updated.id, 1);
      expect(updated.name, 'Orpheus Telos');
      expect(updated.level, 10);
      expect(original.level, 1);
    });

    test('stats getter should return correct map', () {
      const PersonaModel persona = PersonaModel(
        id: 1,
        name: 'Test',
        arcana: 'Fool',
        level: 1,
        strength: 10,
        magic: 15,
        endurance: 8,
        agility: 12,
        luck: 9,
      );

      final Map<String, int> stats = persona.stats;

      expect(stats['STR'], 10);
      expect(stats['MAG'], 15);
      expect(stats['END'], 8);
      expect(stats['AGI'], 12);
      expect(stats['LUK'], 9);
    });
  });
}
