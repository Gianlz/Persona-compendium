import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

import '../../features/persona/data/models/persona_model.dart';

/// Service for local database operations using Sembast (NoSQL).
class DatabaseService {
  static Database? _database;
  static final StoreRef<int, Map<String, Object?>> _personaStore =
      intMapStoreFactory.store('personas');

  /// Gets or initializes the database instance.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      return databaseFactoryWeb.openDatabase('persona3_compendium');
    }
    final String dir = (await getApplicationDocumentsDirectory()).path;
    final String dbPath = '$dir/persona3_compendium.db';
    return databaseFactoryIo.openDatabase(dbPath);
  }

  /// Saves a single persona to local database.
  Future<void> savePersona(PersonaModel persona) async {
    final Database db = await database;
    await _personaStore.record(persona.id).put(db, persona.toJson());
  }

  /// Saves multiple personas to local database.
  Future<void> savePersonas(List<PersonaModel> personas) async {
    final Database db = await database;
    await db.transaction((Transaction txn) async {
      for (final PersonaModel persona in personas) {
        await _personaStore.record(persona.id).put(txn, persona.toJson());
      }
    });
  }

  /// Gets all personas from local database.
  Future<List<PersonaModel>> getPersonas() async {
    final Database db = await database;
    final List<RecordSnapshot<int, Map<String, Object?>>> records =
        await _personaStore.find(db);
    return records
        .map((RecordSnapshot<int, Map<String, Object?>> r) =>
            PersonaModel.fromJson(r.value))
        .toList();
  }

  /// Gets a persona by ID from local database.
  Future<PersonaModel?> getPersonaById(int id) async {
    final Database db = await database;
    final Map<String, Object?>? data = await _personaStore.record(id).get(db);
    if (data != null) {
      return PersonaModel.fromJson(data);
    }
    return null;
  }

  /// Deletes a persona from local database.
  Future<void> deletePersona(int id) async {
    final Database db = await database;
    await _personaStore.record(id).delete(db);
  }
}
