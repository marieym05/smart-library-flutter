import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/utilisateur_provider.dart';

class GestionUtilisateursScreen extends StatefulWidget {
  const GestionUtilisateursScreen({super.key});

  @override
  State<GestionUtilisateursScreen> createState() =>
      _GestionUtilisateursScreenState();
}

class _GestionUtilisateursScreenState
    extends State<GestionUtilisateursScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<UtilisateurProvider>(
      context,
      listen: false,
    ).chargerUtilisateurs());
  }

  void _confirmerSuppression(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer la suppression'),
        content:
        const Text('Voulez-vous vraiment supprimer cet utilisateur ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Provider.of<UtilisateurProvider>(context, listen: false)
                  .supprimer(id);
              Navigator.pop(context);
            },
            child: const Text(
              'Supprimer',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UtilisateurProvider>(context);

    return Scaffold(
      body: provider.chargement
          ? const Center(child: CircularProgressIndicator())
          : provider.utilisateurs.isEmpty
          ? const Center(child: Text('Aucun utilisateur'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: provider.utilisateurs.length,
        itemBuilder: (context, index) {
          final utilisateur = provider.utilisateurs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: utilisateur.role == 'ADMIN'
                    ? const Color(0xFF1565C0)
                    : Colors.green,
                child: Text(
                  utilisateur.nom[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                utilisateur.nom,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(utilisateur.email),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: utilisateur.role == 'ADMIN'
                          ? const Color(0xFF1565C0)
                          : Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      utilisateur.role,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (utilisateur.role != 'ADMIN')
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () =>
                          _confirmerSuppression(utilisateur.id!),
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