import 'package:flutter_test/flutter_test.dart';
import 'package:persona3_compendium/features/persona/data/models/persona_model.dart';

void main() {
  group('PersonaModel Parsing', () {
    test('should parse affinities correctly from valid lists', () {
      final Map<String, Object?> json = <String, Object?>{
        'id': 1,
        'name': 'Test',
        'arcana': 'Fool',
        'level': 1,
        'weak': <String>['Fire', 'Ice'],
        'resists': <String>['Electric'],
        'reflects': <String>['Wind'],
        'absorbs': <String>['Dark'],
        'nullifies': <String>['Light'],
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.weak, <String>['Fire', 'Ice']);
      expect(persona.resists, <String>['Electric']);
      expect(persona.reflects, <String>['Wind']);
      expect(persona.absorbs, <String>['Dark']);
      expect(persona.nullifies, <String>['Light']);
    });

    test('should return empty lists for null affinities', () {
      final Map<String, Object?> json = <String, Object?>{
        'id': 1,
        'name': 'Test',
        'arcana': 'Fool',
        'level': 1,
        'weak': null,
        'resists': null,
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.weak, isEmpty);
      expect(persona.resists, isEmpty);
      expect(persona.reflects, isEmpty);
      expect(persona.absorbs, isEmpty);
      expect(persona.nullifies, isEmpty);
    });

    test('should parse stats correctly', () {
      final Map<String, Object?> json = <String, Object?>{
        'id': 1,
        'name': 'Test',
        'arcana': 'Fool',
        'level': 50,
        'strength': 30,
        'magic': 40,
        'endurance': 25,
        'agility': 35,
        'luck': 20,
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.strength, 30);
      expect(persona.magic, 40);
      expect(persona.endurance, 25);
      expect(persona.agility, 35);
      expect(persona.luck, 20);
    });

    test('should handle image and description fields', () {
      final Map<String, Object?> json = <String, Object?>{
        'id': 1,
        'name': 'Orpheus',
        'arcana': 'Fool',
        'level': 1,
        'image': 'https://example.com/orpheus.png',
        'description': 'A poet of Greek mythology.',
      };

      final PersonaModel persona = PersonaModel.fromJson(json);

      expect(persona.image, 'https://example.com/orpheus.png');
      expect(persona.description, 'A poet of Greek mythology.');
    });
  });
}
