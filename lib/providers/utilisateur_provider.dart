import 'package:flutter/material.dart';
import '../models/utilisateur.dart';
import '../services/utilisateur_service.dart';

class UtilisateurProvider extends ChangeNotifier {
  final UtilisateurService _service = UtilisateurService();

  Utilisateur? _utilisateurConnecte;
  List<Utilisateur> _utilisateurs = [];
  bool _chargement = false;

  Utilisateur? get utilisateurConnecte => _utilisateurConnecte;
  List<Utilisateur> get utilisateurs => _utilisateurs;
  bool get chargement => _chargement;
  bool get estConnecte => _utilisateurConnecte != null;
  bool get estAdmin => _utilisateurConnecte?.role == 'ADMIN';

  Future<bool> connecter(String email, String motDePasse) async {
    _chargement = true;
    notifyListeners();
    _utilisateurConnecte = await _service.connecter(email, motDePasse);
    _chargement = false;
    notifyListeners();
    return _utilisateurConnecte != null;
  }

  Future<bool> inscrire(Utilisateur utilisateur) async {
    _chargement = true;
    notifyListeners();
    final result = await _service.inscrire(utilisateur);
    _chargement = false;
    notifyListeners();
    return result != null;
  }

  Future<bool> modifier(int id, Utilisateur utilisateur) async {
    _chargement = true;
    notifyListeners();
    final result = await _service.modifier(id, utilisateur);
    if (result != null) {
      _utilisateurConnecte = result;
    }
    _chargement = false;
    notifyListeners();
    return result != null;
  }

  Future<void> chargerUtilisateurs() async {
    _chargement = true;
    notifyListeners();
    _utilisateurs = await _service.getTousLesUtilisateurs();
    _chargement = false;
    notifyListeners();
  }

  Future<void> supprimer(int id) async {
    await _service.supprimer(id);
    await chargerUtilisateurs();
  }

  void deconnecter() {
    _utilisateurConnecte = null;
    notifyListeners();
  }
}