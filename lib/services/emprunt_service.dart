import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/emprunt.dart';

class EmpruntService {
  final String baseUrl = 'http://192.168.100.8:8080/api/emprunts';

  Future<List<Emprunt>> getTousLesEmprunts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Emprunt.fromJson(e)).toList();
    }
    return [];
  }

  Future<List<Emprunt>> getEmpruntsParUtilisateur(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/utilisateur/$id'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Emprunt.fromJson(e)).toList();
    }
    return [];
  }

  Future<Emprunt?> demanderEmprunt(Emprunt emprunt) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(emprunt.toJson()),
    );
    if (response.statusCode == 200) {
      return Emprunt.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Emprunt?> confirmer(int id) async {
    final response = await http.put(Uri.parse('$baseUrl/confirmer/$id'));
    if (response.statusCode == 200) {
      return Emprunt.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Emprunt?> refuser(int id) async {
    final response = await http.put(Uri.parse('$baseUrl/refuser/$id'));
    if (response.statusCode == 200) {
      return Emprunt.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Emprunt?> retourner(int id) async {
    final response = await http.put(Uri.parse('$baseUrl/retourner/$id'));
    if (response.statusCode == 200) {
      return Emprunt.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<bool> supprimer(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}