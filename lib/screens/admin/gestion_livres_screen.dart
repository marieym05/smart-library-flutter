import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/livre_provider.dart';
import '../../models/livre.dart';

class GestionLivresScreen extends StatefulWidget {
  const GestionLivresScreen({super.key});

  @override
  State<GestionLivresScreen> createState() => _GestionLivresScreenState();
}

class _GestionLivresScreenState extends State<GestionLivresScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<LivreProvider>(context, listen: false).chargerLivres());
  }

  void _afficherFormulaire({Livre? livre}) {
    final l10n = AppLocalizations.of(context)!;
    final _titreController =
    TextEditingController(text: livre?.titre ?? '');
    final _auteurController =
    TextEditingController(text: livre?.auteur ?? '');
    final _categorieController =
    TextEditingController(text: livre?.categorie ?? '');
    final _descriptionController =
    TextEditingController(text: livre?.description ?? '');
    final _quantiteController =
    TextEditingController(text: livre?.quantite.toString() ?? '1');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                livre == null ? l10n.ajouterLivre : l10n.modifierLivre,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _titreController,
                decoration: InputDecoration(
                  labelText: l10n.titreObligatoire,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _auteurController,
                decoration: InputDecoration(
                  labelText: l10n.auteurObligatoire,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _categorieController,
                decoration: InputDecoration(
                  labelText: l10n.categorie,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descriptionController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: l10n.description,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _quantiteController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.quantiteObligatoire,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    if (_titreController.text.isEmpty ||
                        _auteurController.text.isEmpty) {
                      return;
                    }
                    final nouveauLivre = Livre(
                      id: livre?.id,
                      titre: _titreController.text.trim(),
                      auteur: _auteurController.text.trim(),
                      categorie: _categorieController.text.trim(),
                      description: _descriptionController.text.trim(),
                      quantite: int.tryParse(_quantiteController.text) ?? 1,
                      disponible:
                      (int.tryParse(_quantiteController.text) ?? 1) > 0,
                    );
                    final provider = Provider.of<LivreProvider>(
                      context,
                      listen: false,
                    );
                    if (livre == null) {
                      await provider.ajouter(nouveauLivre);
                    } else {
                      await provider.modifier(livre.id!, nouveauLivre);
                    }
                    if (!mounted) return;
                    Navigator.pop(context);
                  },
                  child: Text(
                    livre == null ? l10n.ajouter : l10n.modifier,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _confirmerSuppression(int id) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.confirmerSuppressionLivre),
        content: Text(l10n.voulezVousSupprimerLivre),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.annuler),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Provider.of<LivreProvider>(context, listen: false).supprimer(id);
              Navigator.pop(context);
            },
            child: Text(
              l10n.supprimer,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LivreProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: provider.chargement
          ? const Center(child: CircularProgressIndicator())
          : provider.livres.isEmpty
          ? Center(child: Text(l10n.aucunLivre))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.livres.length,
        itemBuilder: (context, index) {
          final livre = provider.livres[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.menu_book,
                color: Color(0xFF1565C0),
                size: 36,
              ),
              title: Text(
                livre.titre,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${livre.auteur} • Qté: ${livre.quantite}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: livre.disponible
                          ? Colors.green
                          : Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      livre.disponible ? l10n.dispoAbbreviation : l10n.indispoAbbreviation,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _afficherFormulaire(livre: livre),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _confirmerSuppression(livre.id!),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _afficherFormulaire(),
        backgroundColor: const Color(0xFF1565C0),
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          l10n.ajouterLivre,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
