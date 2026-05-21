import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/utilisateur.dart';

class UtilisateurService {
  final String baseUrl = 'http://192.168.100.8:8080/api/utilisateurs';

  Future<Utilisateur?> connecter(String email, String motDePasse) async {
    final response = await http.post(
      Uri.parse('$baseUrl/connexion'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'motDePasse': motDePasse}),
    );
    if (response.statusCode == 200) {
      return Utilisateur.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Utilisateur?> inscrire(Utilisateur utilisateur) async {
    final response = await http.post(
      Uri.parse('$baseUrl/inscription'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(utilisateur.toJson()),
    );
    if (response.statusCode == 200) {
      return Utilisateur.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Utilisateur?> modifier(int id, Utilisateur utilisateur) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(utilisateur.toJson()),
    );
    if (response.statusCode == 200) {
      return Utilisateur.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<List<Utilisateur>> getTousLesUtilisateurs() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => Utilisateur.fromJson(e)).toList();
    }
    return [];
  }

  Future<bool> supprimer(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    return response.statusCode == 200;
  }
}