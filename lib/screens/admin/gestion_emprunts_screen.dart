import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/emprunt_provider.dart';

class GestionEmpruntsScreen extends StatefulWidget {
  const GestionEmpruntsScreen({super.key});

  @override
  State<GestionEmpruntsScreen> createState() => _GestionEmpruntsScreenState();
}

class _GestionEmpruntsScreenState extends State<GestionEmpruntsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<EmpruntProvider>(context, listen: false).chargerEmprunts());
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
          ? Center(child: Text(l10n.aucunEmprunt))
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
                      Text(emprunt.utilisateur.nom),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.menu_book,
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
                  // Boutons d'action selon le statut
                  if (emprunt.status == 'EN_ATTENTE')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton.icon(
                          onPressed: () async {
                            await provider.confirmer(emprunt.id!);
                            if (!mounted) return;
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(l10n.empruntConfirme),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_circle,
                              color: Colors.green),
                          label: Text(
                            l10n.confirmer,
                            style: const TextStyle(color: Colors.green),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            await provider.refuser(emprunt.id!);
                            if (!mounted) return;
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(l10n.empruntRefuse),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                          icon: const Icon(Icons.cancel,
                              color: Colors.red),
                          label: Text(
                            l10n.refuser,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  if (emprunt.status == 'CONFIRME')
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          await provider.retourner(emprunt.id!);
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.retourEnregistre),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        icon: const Icon(Icons.assignment_return,
                            color: Colors.blue),
                        label: Text(
                          l10n.marquerRetourne,
                          style: const TextStyle(color: Colors.blue),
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
