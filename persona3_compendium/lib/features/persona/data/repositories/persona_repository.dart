import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../../core/services/env_service.dart';
import '../models/persona_model.dart';

/// Repository for fetching and saving Persona data.
class PersonaRepository {
  final http.Client _client;

  PersonaRepository({http.Client? client}) : _client = client ?? http.Client();

  String _getApiUrl(String endpoint) {
    final String baseUrl = EnvService.apiBaseUrl;
    final String fullUrl = '$baseUrl$endpoint';
    if (kIsWeb) {
      return 'https://corsproxy.io/?${Uri.encodeComponent(fullUrl)}';
    }
    return fullUrl;
  }

  String _getPhpUrl(String endpoint) {
    final String baseUrl = EnvService.phpServiceUrl;
    return '$baseUrl$endpoint';
  }

  /// Fetches all personas from the external API.
  Future<List<PersonaModel>> fetchPersonas() async {
    final Uri url = Uri.parse(_getApiUrl('/personas/'));
    final http.Response response = await _client.get(url);

    if (response.statusCode == 200) {
      final Object? decoded = jsonDecode(response.body);
      if (decoded is List<Object?>) {
        return decoded
            .whereType<Map<String, Object?>>()
            .map(PersonaModel.fromJson)
            .toList();
      }
      throw Exception('Invalid response format');
    }
    throw Exception('Failed to fetch: ${response.statusCode}');
  }

  /// Fetches personas from PHP service.
  Future<List<PersonaModel>> fetchFromPhp() async {
    final Uri url = Uri.parse(_getPhpUrl('/personas.php'));
    final http.Response response = await _client.get(url);

    if (response.statusCode == 200) {
      final Object? decoded = jsonDecode(response.body);
      if (decoded is List<Object?>) {
        return decoded
            .whereType<Map<String, Object?>>()
            .map(PersonaModel.fromJson)
            .toList();
      }
      return <PersonaModel>[];
    }
    throw Exception('Failed to fetch from PHP: ${response.statusCode}');
  }

  /// Saves a persona to PHP service.
  Future<bool> saveToPhp(PersonaModel persona) async {
    final Uri url = Uri.parse(_getPhpUrl('/personas.php'));
    final http.Response response = await _client.post(
      url,
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(persona.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    final Object? body = jsonDecode(response.body);
    if (body is Map<String, Object?>) {
      final Object? error = body['error'];
      if (error is String) {
        throw Exception(error);
      }
    }
    throw Exception('Failed to save: ${response.statusCode}');
  }

  /// Deletes a persona from PHP service.
  Future<bool> deleteFromPhp(int id) async {
    final Uri url = Uri.parse(_getPhpUrl('/personas.php?id=$id'));
    final http.Response response = await _client.delete(url);
    return response.statusCode == 200;
  }
}
