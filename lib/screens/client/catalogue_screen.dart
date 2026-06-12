import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/livre_provider.dart';
import '../../models/livre.dart';
import '../../providers/utilisateur_provider.dart';
import '../../providers/emprunt_provider.dart';
import '../../models/emprunt.dart';

class CatalogueScreen extends StatefulWidget {
  const CatalogueScreen({super.key});

  @override
  State<CatalogueScreen> createState() => _CatalogueScreenState();
}

class _CatalogueScreenState extends State<CatalogueScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<LivreProvider>(context, listen: false).chargerLivres());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LivreProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    // Grouper les livres par catégorie
    final Map<String, List<Livre>> livresParCategorie = {};
    for (var livre in provider.livres) {
      final categorie = (livre.categorie == null || livre.categorie!.isEmpty)
          ? 'Autre'
          : livre.categorie!;
      livresParCategorie.putIfAbsent(categorie, () => []).add(livre);
    }

    return provider.chargement
        ? const Center(child: CircularProgressIndicator())
        : livresParCategorie.isEmpty
        ? Center(child: Text(l10n.aucuneCategorie))
        : ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: livresParCategorie.keys.length,
      itemBuilder: (context, index) {
        final categorie = livresParCategorie.keys.elementAt(index);
        final livres = livresParCategorie[categorie]!;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF1565C0),
              child: Icon(Icons.category, color: Colors.white),
            ),
            title: Text(
              categorie,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(l10n.livreNombre(livres.length)),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LivresCategorieScreen(
                    categorie: categorie,
                    livres: livres,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class LivresCategorieScreen extends StatefulWidget {
  final String categorie;
  final List<Livre> livres;

  const LivresCategorieScreen({
    super.key,
    required this.categorie,
    required this.livres,
  });

  @override
  State<LivresCategorieScreen> createState() => _LivresCategorieScreenState();
}

class _LivresCategorieScreenState extends State<LivresCategorieScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: Text(
          widget.categorie,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.livres.length,
        itemBuilder: (context, index) {
          final livre = widget.livres[index];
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
                            Text(
                              livre.auteur,
                              style: const TextStyle(color: Colors.grey),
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
                          livre.disponible ? l10n.disponible : l10n.indisponible,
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
                        style:
                        const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  if (livre.disponible)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          final utilisateur =
                              Provider.of<UtilisateurProvider>(context,
                                  listen: false)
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

                          if (!mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                succes
                                    ? l10n.demandeEmpruntEnvoyee
                                    : l10n.erreurDemandeEmprunt,
                              ),
                              backgroundColor:
                              succes ? Colors.green : Colors.red,
                            ),
                          );
                        },
                        icon: const Icon(Icons.swap_horiz,
                            color: Color(0xFF1565C0)),
                        label: Text(
                          l10n.demanderEmprunt,
                          style: const TextStyle(color: Color(0xFF1565C0)),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
