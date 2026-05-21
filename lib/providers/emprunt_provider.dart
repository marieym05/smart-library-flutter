import 'package:flutter/material.dart';
import '../models/emprunt.dart';
import '../services/emprunt_service.dart';

class EmpruntProvider extends ChangeNotifier {
  final EmpruntService _service = EmpruntService();

  List<Emprunt> _emprunts = [];
  bool _chargement = false;

  List<Emprunt> get emprunts => _emprunts;
  bool get chargement => _chargement;

  Future<void> chargerEmprunts() async {
    _chargement = true;
    notifyListeners();
    _emprunts = await _service.getTousLesEmprunts();
    _chargement = false;
    notifyListeners();
  }

  Future<void> chargerEmpruntsUtilisateur(int id) async {
    _chargement = true;
    notifyListeners();
    _emprunts = await _service.getEmpruntsParUtilisateur(id);
    _chargement = false;
    notifyListeners();
  }

  Future<bool> demanderEmprunt(Emprunt emprunt) async {
    final result = await _service.demanderEmprunt(emprunt);
    if (result != null) await chargerEmprunts();
    return result != null;
  }

  Future<bool> confirmer(int id) async {
    final result = await _service.confirmer(id);
    if (result != null) await chargerEmprunts();
    return result != null;
  }

  Future<bool> refuser(int id) async {
    final result = await _service.refuser(id);
    if (result != null) await chargerEmprunts();
    return result != null;
  }

  Future<bool> retourner(int id) async {
    final result = await _service.retourner(id);
    if (result != null) await chargerEmprunts();
    return result != null;
  }

  Future<void> supprimer(int id) async {
    await _service.supprimer(id);
    await chargerEmprunts();
  }
}