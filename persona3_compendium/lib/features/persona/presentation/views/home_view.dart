import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_constants.dart';
import '../controllers/persona_controller.dart';
import 'persona_list_view.dart';
import 'persona_form_view.dart';

/// Main home view with tab navigation.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppConstants.appName),
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: () => Get.find<PersonaController>().loadPersonas(),
            ),
          ],
          bottom: const TabBar(
            tabs: <Widget>[
              Tooltip(
                message: 'View all personas',
                child: Tab(icon: Icon(Icons.list), text: 'Compendium'),
              ),
              Tooltip(
                message: 'Create a new persona',
                child: Tab(icon: Icon(Icons.add), text: 'Add Persona'),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: <Widget>[
            PersonaListView(),
            PersonaFormView(),
          ],
        ),
      ),
    );
  }
}
