import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:integration_test/integration_test.dart';
import 'package:persona3_compendium/core/constants/app_constants.dart';
import 'package:persona3_compendium/core/theme/app_theme.dart';
import 'package:persona3_compendium/features/persona/presentation/controllers/persona_controller.dart';
import 'package:persona3_compendium/features/persona/presentation/views/home_view.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Integration Tests', () {
    testWidgets('should navigate through tabs and show form',
        (WidgetTester tester) async {
      Get.put<PersonaController>(PersonaController());

      await tester.pumpWidget(
        GetMaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.darkTheme,
          home: const HomeView(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify initial tab (Compendium)
      expect(find.text('Compendium'), findsOneWidget);
      expect(find.text('Add Persona'), findsOneWidget);

      // Tap on Add Persona tab
      await tester.tap(find.text('Add Persona'));
      await tester.pumpAndSettle();

      // Verify stepper is present with correct steps
      expect(find.byType(Stepper), findsOneWidget);
      expect(find.text('Basic Info'), findsOneWidget);
      expect(find.text('Stats'), findsOneWidget);
      expect(find.text('Affinities'), findsOneWidget);
      expect(find.text('Confirm'), findsOneWidget);

      // Verify form fields are present
      expect(find.text('Persona Name'), findsOneWidget);

      // Tap back to Compendium tab
      await tester.tap(find.text('Compendium'));
      await tester.pumpAndSettle();

      // Verify search field is visible
      expect(find.byType(TextField), findsOneWidget);

      // Verify refresh button with tooltip
      expect(find.byTooltip('Refresh'), findsOneWidget);

      Get.delete<PersonaController>();
    });

    testWidgets('should show TabBar navigation', (WidgetTester tester) async {
      Get.put<PersonaController>(PersonaController());

      await tester.pumpWidget(
        GetMaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.darkTheme,
          home: const HomeView(),
        ),
      );

      await tester.pumpAndSettle();

      // Verify TabBar is present
      expect(find.byType(TabBar), findsOneWidget);
      expect(find.byType(TabBarView), findsOneWidget);

      // Verify tab icons
      expect(find.byIcon(Icons.list), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);

      Get.delete<PersonaController>();
    });
  });
}
