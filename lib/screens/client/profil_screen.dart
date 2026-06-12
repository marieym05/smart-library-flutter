import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bibliotheque_app/l10n/app_localizations.dart';
import '../../providers/locale_provider.dart';
import '../../providers/utilisateur_provider.dart';
import '../../models/utilisateur.dart';
import '../login_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  late TextEditingController _nomController;
  late TextEditingController _emailController;
  late TextEditingController _motDePasseController;
  bool _motDePasseVisible = false;
  bool _enEdition = false;

  @override
  void initState() {
    super.initState();
    final utilisateur = Provider.of<UtilisateurProvider>(
      context,
      listen: false,
    ).utilisateurConnecte;
    _nomController = TextEditingController(text: utilisateur?.nom ?? '');
    _emailController = TextEditingController(text: utilisateur?.email ?? '');
    _motDePasseController =
        TextEditingController(text: utilisateur?.motDePasse ?? '');
  }

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _motDePasseController.dispose();
    super.dispose();
  }

  Future<void> _sauvegarder() async {
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<UtilisateurProvider>(context, listen: false);
    final utilisateur = provider.utilisateurConnecte;

    final nouveauProfil = Utilisateur(
      id: utilisateur!.id,
      nom: _nomController.text.trim(),
      email: _emailController.text.trim(),
      motDePasse: _motDePasseController.text.trim(),
      role: utilisateur.role,
    );

    final succes = await provider.modifier(utilisateur.id!, nouveauProfil);

    if (!mounted) return;

    if (succes) {
      setState(() => _enEdition = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.profilMisAJour),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.erreurMiseAJour),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final utilisateur =
        Provider.of<UtilisateurProvider>(context).utilisateurConnecte;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        title: Text(
          l10n.monProfil,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(_enEdition ? Icons.close : Icons.edit),
            onPressed: () => setState(() => _enEdition = !_enEdition),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFF1565C0),
              child: Text(
                utilisateur?.nom[0].toUpperCase() ?? 'U',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: utilisateur?.role == 'ADMIN'
                    ? const Color(0xFF1565C0)
                    : Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                utilisateur?.role ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Formulaire
            TextField(
              controller: _nomController,
              enabled: _enEdition,
              decoration: InputDecoration(
                labelText: l10n.nom,
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              enabled: _enEdition,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: l10n.email,
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _motDePasseController,
              enabled: _enEdition,
              obscureText: !_motDePasseVisible,
              decoration: InputDecoration(
                labelText: l10n.motDePasse,
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    _motDePasseVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() => _motDePasseVisible = !_motDePasseVisible);
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_enEdition)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _sauvegarder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    l10n.sauvegarder,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            // Choix de la langue
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.language, color: Color(0xFF1565C0)),
                        const SizedBox(width: 12),
                        Text(
                          l10n.langue,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Consumer<LocaleProvider>(
                      builder: (context, localeProvider, child) {
                        return DropdownButton<String>(
                          value: localeProvider.locale.languageCode,
                          underline: const SizedBox(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              localeProvider.changerLocale(newValue);
                            }
                          },
                          items: const [
                            DropdownMenuItem<String>(
                              value: 'fr',
                              child: Text('Français'),
                            ),
                            DropdownMenuItem<String>(
                              value: 'ar',
                              child: Text('العربية'),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Bouton déconnexion
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: () {
                  Provider.of<UtilisateurProvider>(context, listen: false)
                      .deconnecter();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: Text(
                  l10n.seDeconnecter,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
