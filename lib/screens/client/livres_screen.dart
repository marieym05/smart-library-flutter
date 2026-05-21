import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/livre_provider.dart';
import '../../providers/utilisateur_provider.dart';
import '../../providers/emprunt_provider.dart';
import '../../models/livre.dart';
import '../../models/emprunt.dart';

class LivresScreen extends StatefulWidget {
  const LivresScreen({super.key});

  @override
  State<LivresScreen> createState() => _LivresScreenState();
}

class _LivresScreenState extends State<LivresScreen> {
  final _rechercheController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<LivreProvider>(context, listen: false).chargerLivres());
  }

  @override
  void dispose() {
    _rechercheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LivreProvider>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _rechercheController,
            decoration: InputDecoration(
              hintText: 'Rechercher un livre...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _rechercheController.clear();
                  provider.chargerLivres();
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (valeur) {
              if (valeur.isNotEmpty) {
                provider.rechercher(valeur);
              } else {
                provider.chargerLivres();
              }
            },
          ),
        ),
        Expanded(
          child: provider.chargement
              ? const Center(child: CircularProgressIndicator())
              : provider.livres.isEmpty
              ? const Center(child: Text('Aucun livre disponible'))
              : ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _rechercheController.text.isNotEmpty
                ? provider.livresRecherche.length
                : provider.livres.length,
            itemBuilder: (context, index) {
              final livre = _rechercheController.text.isNotEmpty
                  ? provider.livresRecherche[index]
                  : provider.livres[index];
              return _CarteLivre(livre: livre);
            },
          ),
        ),
      ],
    );
  }
}

class _CarteLivre extends StatelessWidget {
  final Livre livre;

  const _CarteLivre({required this.livre});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.menu_book,
                    color: Color(0xFF1565C0),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        livre.titre,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        livre.auteur,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      if (livre.categorie != null)
                        Text(
                          livre.categorie!,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: livre.disponible ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    livre.disponible ? 'Disponible' : 'Indisponible',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            if (livre.description != null && livre.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  livre.description!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
            if (livre.disponible)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () async {
                    final utilisateur =
                        Provider.of<UtilisateurProvider>(context, listen: false)
                            .utilisateurConnecte;
                    final emprunt = Emprunt(
                      utilisateur: utilisateur!,
                      livre: livre,
                      status: 'EN_ATTENTE',
                    );
                    final succes = await Provider.of<EmpruntProvider>(
                      context,
                      listen: false,
                    ).demanderEmprunt(emprunt);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          succes
                              ? 'Demande d\'emprunt envoyée !'
                              : 'Erreur lors de la demande',
                        ),
                        backgroundColor: succes ? Colors.green : Colors.red,
                      ),
                    );
                  },
                  icon: const Icon(Icons.swap_horiz, color: Color(0xFF1565C0)),
                  label: const Text(
                    'Demander emprunt',
                    style: TextStyle(color: Color(0xFF1565C0)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}