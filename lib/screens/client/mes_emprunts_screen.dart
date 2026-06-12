import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/emprunt_provider.dart';
import '../../providers/utilisateur_provider.dart';

class MesEmpruntsScreen extends StatefulWidget {
  const MesEmpruntsScreen({super.key});

  @override
  State<MesEmpruntsScreen> createState() => _MesEmpruntsScreenState();
}

class _MesEmpruntsScreenState extends State<MesEmpruntsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final utilisateur = Provider.of<UtilisateurProvider>(
        context,
        listen: false,
      ).utilisateurConnecte;
      if (utilisateur != null) {
        Provider.of<EmpruntProvider>(
          context,
          listen: false,
        ).chargerEmpruntsUtilisateur(utilisateur.id!);
      }
    });
  }

  Color _couleurStatut(String statut) {
    switch (statut) {
      case 'EN_ATTENTE':
        return Colors.orange;
      case 'CONFIRME':
        return Colors.blue;
      case 'RETOURNE':
        return Colors.green;
      case 'REFUSE':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _libelleStatut(String statut, AppLocalizations l10n) {
    switch (statut) {
      case 'EN_ATTENTE':
        return l10n.enAttente;
      case 'CONFIRME':
        return l10n.statutConfirme;
      case 'RETOURNE':
        return l10n.statutRetourne;
      case 'REFUSE':
        return l10n.statutRefuse;
      default:
        return statut;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmpruntProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: provider.chargement
          ? const Center(child: CircularProgressIndicator())
          : provider.emprunts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.swap_horiz, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              l10n.aucunEmpruntAttente,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.emprunts.length,
        itemBuilder: (context, index) {
          final emprunt = provider.emprunts[index];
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          emprunt.livre.titre,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _couleurStatut(emprunt.status),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _libelleStatut(emprunt.status, l10n),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person,
                          size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(emprunt.livre.auteur),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        l10n.demandeDate(emprunt.loanDate ?? "-"),
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  if (emprunt.returnDate != null)
                    Row(
                      children: [
                        const Icon(Icons.event,
                            size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          l10n.retourPrevu(emprunt.returnDate!),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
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
