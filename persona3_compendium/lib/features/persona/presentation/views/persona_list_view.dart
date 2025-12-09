import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/persona_card.dart';
import '../../data/models/persona_model.dart';
import '../controllers/persona_controller.dart';
import 'persona_detail_view.dart';

/// View displaying the list of personas.
class PersonaListView extends GetView<PersonaController> {
  const PersonaListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        _SearchBar(),
        Expanded(child: _PersonaList()),
      ],
    );
  }
}

class _SearchBar extends GetView<PersonaController> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Search by name or arcana...',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: controller.filterPersonas,
      ),
    );
  }
}

class _PersonaList extends GetView<PersonaController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const LoadingWidget(message: 'Loading personas...');
      }

      if (controller.errorMessage.value.isNotEmpty &&
          controller.filteredPersonas.isEmpty) {
        return AppErrorWidget(
          message: controller.errorMessage.value,
          onRetry: controller.loadPersonas,
        );
      }

      if (controller.filteredPersonas.isEmpty) {
        return const Center(
          child: Text('No personas found'),
        );
      }

      return RefreshIndicator(
        onRefresh: controller.loadPersonas,
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.filteredPersonas.length,
          itemBuilder: (BuildContext context, int index) {
            final PersonaModel persona = controller.filteredPersonas[index];
            return PersonaCard(
              persona: persona,
              onTap: () => _showPersonaDetail(context, persona),
            );
          },
        ),
      );
    });
  }

  void _showPersonaDetail(BuildContext context, PersonaModel persona) {
    controller.selectPersona(persona);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) => const PersonaDetailView(),
    );
  }
}
