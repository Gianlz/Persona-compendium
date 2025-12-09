import 'package:get/get.dart';
import '../../../../core/services/database_service.dart';
import '../../data/models/persona_model.dart';
import '../../data/repositories/persona_repository.dart';

/// Controller for managing Persona data and state.
class PersonaController extends GetxController {
  final PersonaRepository _repository;
  final DatabaseService _databaseService;

  PersonaController({
    PersonaRepository? repository,
    DatabaseService? databaseService,
  })  : _repository = repository ?? PersonaRepository(),
        _databaseService = databaseService ?? DatabaseService();

  final RxList<PersonaModel> personas = <PersonaModel>[].obs;
  final RxList<PersonaModel> filteredPersonas = <PersonaModel>[].obs;
  final Rx<PersonaModel?> selectedPersona = Rx<PersonaModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPersonas();
  }

  /// Loads personas from API and caches locally.
  Future<void> loadPersonas() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final List<PersonaModel> apiPersonas = await _repository.fetchPersonas();
      if (apiPersonas.isNotEmpty) {
        personas.assignAll(apiPersonas);
        filteredPersonas.assignAll(apiPersonas);
        await _databaseService.savePersonas(apiPersonas);
      } else {
        final List<PersonaModel> cached =
            await _databaseService.getPersonas();
        personas.assignAll(cached);
        filteredPersonas.assignAll(cached);
      }
    } catch (e) {
      errorMessage.value = e.toString();
      final List<PersonaModel> cached = await _databaseService.getPersonas();
      personas.assignAll(cached);
      filteredPersonas.assignAll(cached);
    } finally {
      isLoading.value = false;
    }
  }

  /// Filters personas by name or arcana.
  void filterPersonas(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredPersonas.assignAll(personas);
    } else {
      final String lowerQuery = query.toLowerCase();
      filteredPersonas.assignAll(
        personas.where((PersonaModel p) =>
            p.name.toLowerCase().contains(lowerQuery) ||
            p.arcana.toLowerCase().contains(lowerQuery)),
      );
    }
  }

  /// Selects a persona for detail view.
  void selectPersona(PersonaModel persona) {
    selectedPersona.value = persona;
  }

  /// Saves a new persona to PHP service and local NoSQL database.
  Future<bool> savePersona(PersonaModel persona) async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      // Save to PHP service (required)
      final bool phpSuccess = await _repository.saveToPhp(persona);
      if (!phpSuccess) {
        errorMessage.value = 'Failed to save to PHP service';
        return false;
      }

      // Save to local NoSQL database
      await _databaseService.savePersona(persona);

      // Update lists
      personas.add(persona);
      filteredPersonas.add(persona);

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Loads personas from PHP service.
  Future<void> loadFromPhp() async {
    isLoading.value = true;
    try {
      final List<PersonaModel> phpPersonas = await _repository.fetchFromPhp();
      if (phpPersonas.isNotEmpty) {
        personas.assignAll(phpPersonas);
        filteredPersonas.assignAll(phpPersonas);
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
