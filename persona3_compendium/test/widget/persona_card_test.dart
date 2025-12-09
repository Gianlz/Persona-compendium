import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:persona3_compendium/features/persona/data/models/persona_model.dart';
import 'package:persona3_compendium/shared/widgets/persona_card.dart';

void main() {
  group('PersonaCard Widget', () {
    const PersonaModel testPersona = PersonaModel(
      id: 1,
      name: 'Orpheus',
      arcana: 'Fool',
      level: 1,
      strength: 3,
      magic: 1,
      endurance: 2,
      agility: 3,
      luck: 1,
      weak: <String>['Electric', 'Dark'],
      resists: <String>['Fire'],
      description: 'The master of strings',
    );

    testWidgets('should display persona name', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PersonaCard(
              persona: testPersona,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Orpheus'), findsOneWidget);
    });

    testWidgets('should display persona arcana', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PersonaCard(
              persona: testPersona,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Fool'), findsOneWidget);
    });

    testWidgets('should display persona level', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PersonaCard(
              persona: testPersona,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Lv. 1'), findsOneWidget);
    });

    testWidgets('should call onTap when tapped', (WidgetTester tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PersonaCard(
              persona: testPersona,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PersonaCard));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('should be wrapped in Card widget', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PersonaCard(
              persona: testPersona,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.byType(Card), findsOneWidget);
    });
  });
}
