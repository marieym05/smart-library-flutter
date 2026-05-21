import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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

  String _libelleStatut(String statut) {
    switch (statut) {
      case 'EN_ATTENTE':
        return 'En attente';
      case 'CONFIRME':
        return 'Confirmé';
      case 'RETOURNE':
        return 'Retourné';
      case 'REFUSE':
        return 'Refusé';
      default:
        return statut;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EmpruntProvider>(context);

    return Scaffold(
      body: provider.chargement
          ? const Center(child: CircularProgressIndicator())
          : provider.emprunts.isEmpty
          ? const Center(child: Text('Aucun emprunt'))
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
                          _libelleStatut(emprunt.status),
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
                        'Demande : ${emprunt.loanDate ?? "-"}',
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
                          'Retour prévu : ${emprunt.returnDate}',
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
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text('Emprunt confirmé !'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          icon: const Icon(Icons.check_circle,
                              color: Colors.green),
                          label: const Text(
                            'Confirmer',
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () async {
                            await provider.refuser(emprunt.id!);
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text('Emprunt refusé !'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                          icon: const Icon(Icons.cancel,
                              color: Colors.red),
                          label: const Text(
                            'Refuser',
                            style: TextStyle(color: Colors.red),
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
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Retour enregistré !'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        icon: const Icon(Icons.assignment_return,
                            color: Colors.blue),
                        label: const Text(
                          'Marquer retourné',
                          style: TextStyle(color: Colors.blue),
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