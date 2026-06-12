import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/utilisateur_provider.dart';
import '../../providers/livre_provider.dart';
import '../../providers/emprunt_provider.dart';
import 'gestion_livres_screen.dart';
import 'gestion_emprunts_screen.dart';
import 'gestion_utilisateurs_screen.dart';
import '../login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _indexPage = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final List<Widget> _pages = const [
      _DashboardPage(),
      GestionLivresScreen(),
      GestionEmpruntsScreen(),
      GestionUtilisateursScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: Text(
          l10n.administration,
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Provider.of<UtilisateurProvider>(context, listen: false)
                  .deconnecter();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: _pages[_indexPage],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexPage,
        selectedItemColor: const Color(0xFF1565C0),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _indexPage = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard),
            label: l10n.dashboard,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.menu_book),
            label: l10n.livres,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.swap_horiz),
            label: l10n.emprunts,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.people),
            label: l10n.utilisateurs,
          ),
        ],
      ),
    );
  }
}

class _DashboardPage extends StatefulWidget {
  const _DashboardPage();

  @override
  State<_DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<_DashboardPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<LivreProvider>(context, listen: false).chargerLivres();
      Provider.of<EmpruntProvider>(context, listen: false).chargerEmprunts();
      Provider.of<UtilisateurProvider>(context, listen: false).chargerUtilisateurs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final livres = Provider.of<LivreProvider>(context).livres;
    final emprunts = Provider.of<EmpruntProvider>(context).emprunts;
    final utilisateurs = Provider.of<UtilisateurProvider>(context).utilisateurs;
    final empruntsEnAttente = emprunts.where((e) => e.status == 'EN_ATTENTE').length;
    final empruntsConfirmes = emprunts.where((e) => e.status == 'CONFIRME').length;
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.tableauDeBord,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _CarteStatistique(
                titre: l10n.livres,
                valeur: livres.length.toString(),
                icone: Icons.menu_book,
                couleur: Colors.blue,
                onTap: () {
                  final state = context.findAncestorStateOfType<_DashboardScreenState>();
                  state?.setState(() => state._indexPage = 1);
                },
              ),
              _CarteStatistique(
                titre: l10n.utilisateurs,
                valeur: utilisateurs.length.toString(),
                icone: Icons.people,
                couleur: Colors.green,
                onTap: () {
                  final state = context.findAncestorStateOfType<_DashboardScreenState>();
                  state?.setState(() => state._indexPage = 3);
                },
              ),
              _CarteStatistique(
                titre: l10n.enAttente,
                valeur: empruntsEnAttente.toString(),
                icone: Icons.hourglass_empty,
                couleur: Colors.orange,
                onTap: () {
                  final state = context.findAncestorStateOfType<_DashboardScreenState>();
                  state?.setState(() => state._indexPage = 2);
                },
              ),
              _CarteStatistique(
                titre: l10n.confirmes,
                valeur: empruntsConfirmes.toString(),
                icone: Icons.check_circle,
                couleur: Colors.purple,
                onTap: () {
                  final state = context.findAncestorStateOfType<_DashboardScreenState>();
                  state?.setState(() => state._indexPage = 2);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CarteStatistique extends StatelessWidget {
  final String titre;
  final String valeur;
  final IconData icone;
  final Color couleur;
  final VoidCallback onTap;

  const _CarteStatistique({
    required this.titre,
    required this.valeur,
    required this.icone,
    required this.couleur,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 40, color: couleur),
              const SizedBox(height: 8),
              Text(
                valeur,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: couleur,
                ),
              ),
              Text(
                titre,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
