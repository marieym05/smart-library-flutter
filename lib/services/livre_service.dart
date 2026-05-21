import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/livre.dart';

class LivreService {
  final String baseUrl = 'http://localhost:8080/api/livres';

  Future<List<Livre>> getTousLesLivres() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Livre.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<Livre>> getLivresDisponibles() async {
    final response = await http.get(Uri.parse('$baseUrl/disponibles'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Livre.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<Livre>> rechercher(String query) async {
    final response = await http.get(
      Uri.parse('$baseUrl/recherche?titre=$query'),
    );
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Livre.fromJson(e)).toList();
    }
    return [];
  }

  Future<Livre?> ajouter(Livre livre) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(livre.toJson()),
    );
    if (response.statusCode == 200) {
      return Livre.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Livre?> modifier(int id, Livre livre) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(livre.toJson()),
    );
    if (response.statusCode == 200) {
      return Livre.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<bool> supprimer(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}