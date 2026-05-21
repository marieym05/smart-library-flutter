import 'package:flutter/material.dart';
import '../models/livre.dart';
import '../services/livre_service.dart';

class LivreProvider extends ChangeNotifier {
  final LivreService _service = LivreService();

  List<Livre> _livres = [];
  List<Livre> _livresDisponibles = [];
  List<Livre> _livresRecherche = [];
  bool _chargement = false;

  List<Livre> get livres => _livres;
  List<Livre> get livresDisponibles => _livresDisponibles;
  List<Livre> get livresRecherche => _livresRecherche;
  bool get chargement => _chargement;

  Future<void> chargerLivres() async {
    _chargement = true;
    notifyListeners();
    _livres = await _service.getTousLesLivres();
    _chargement = false;
    notifyListeners();
  }

  Future<void> chargerLivresDisponibles() async {
    _chargement = true;
    notifyListeners();
    _livresDisponibles = await _service.getLivresDisponibles();
    _chargement = false;
    notifyListeners();
  }

  Future<void> rechercher(String query) async {
    _chargement = true;
    notifyListeners();
    _livresRecherche = await _service.rechercher(query);
    _chargement = false;
    notifyListeners();
  }

  Future<bool> ajouter(Livre livre) async {
    final result = await _service.ajouter(livre);
    if (result != null) await chargerLivres();
    return result != null;
  }

  Future<bool> modifier(int id, Livre livre) async {
    final result = await _service.modifier(id, livre);
    if (result != null) await chargerLivres();
    return result != null;
  }

  Future<void> supprimer(int id) async {
    await _service.supprimer(id);
    await chargerLivres();
  }
}