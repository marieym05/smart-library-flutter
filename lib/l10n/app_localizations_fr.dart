// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Bibliothèque';

  @override
  String get connexion => 'Se connecter';

  @override
  String get inscription => 'S\'inscrire';

  @override
  String get email => 'Email';

  @override
  String get motDePasse => 'Mot de passe';

  @override
  String get nom => 'Nom complet';

  @override
  String get pasDeCompte => 'Pas encore de compte ? S\'inscrire';

  @override
  String get dejaunCompte => 'Déjà un compte ? Se connecter';

  @override
  String get accueil => 'Accueil';

  @override
  String get livres => 'Livres';

  @override
  String get reservations => 'Réservations';

  @override
  String get dons => 'Don';

  @override
  String get administration => 'Administration';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get emprunts => 'Emprunts';

  @override
  String get utilisateurs => 'Utilisateurs';

  @override
  String get rechercher => 'Rechercher un livre...';

  @override
  String get disponible => 'Disponible';

  @override
  String get indisponible => 'Indisponible';

  @override
  String get ajouter => 'Ajouter';

  @override
  String get modifier => 'Modifier';

  @override
  String get supprimer => 'Supprimer';

  @override
  String get annuler => 'Annuler';

  @override
  String get confirmer => 'Confirmer';

  @override
  String get accepter => 'Accepter';

  @override
  String get refuser => 'Refuser';

  @override
  String get bienvenue => 'Bienvenue !';

  @override
  String get aucunLivre => 'Aucun livre disponible';

  @override
  String get aucunEmprunt => 'Aucun emprunt';

  @override
  String get aucuneReservation => 'Aucune réservation';

  @override
  String get aucunDon => 'Aucune demande de don';

  @override
  String get envoyerDemande => 'Envoyer la demande';

  @override
  String get nouvelleReservation => 'Nouvelle réservation';

  @override
  String get ajouterLivre => 'Ajouter un livre';

  @override
  String get titre => 'Titre';

  @override
  String get auteur => 'Auteur';

  @override
  String get categorie => 'Catégorie';

  @override
  String get description => 'Description';

  @override
  String get quantite => 'Quantité';

  @override
  String get deconnexion => 'Déconnexion';

  @override
  String get langue => 'Langue';

  @override
  String get mesEmprunts => 'Mes emprunts';

  @override
  String get remplirChamps => 'Veuillez remplir tous les champs';

  @override
  String get inscriptionReussie => 'Inscription réussie ! Connectez-vous.';

  @override
  String get erreurInscription => 'Erreur lors de l\'inscription';

  @override
  String get erreurConnexion => 'Email ou mot de passe incorrect';

  @override
  String get creerCompte => 'Créer un compte';

  @override
  String get monProfil => 'Mon profil';

  @override
  String get profilMisAJour => 'Profil mis à jour avec succès !';

  @override
  String get erreurMiseAJour => 'Erreur lors de la mise à jour';

  @override
  String get sauvegarder => 'Sauvegarder';

  @override
  String get seDeconnecter => 'Se déconnecter';

  @override
  String get enAttente => 'En attente';

  @override
  String get confirmes => 'Confirmés';

  @override
  String get tableauDeBord => 'Tableau de bord';

  @override
  String get empruntConfirme => 'Emprunt confirmé !';

  @override
  String get empruntRefuse => 'Emprunt refusé !';

  @override
  String get retourEnregistre => 'Retour enregistré !';

  @override
  String get marquerRetourne => 'Marquer retourné';

  @override
  String get confirmerSuppressionLivre => 'Confirmer la suppression';

  @override
  String get voulezVousSupprimerLivre =>
      'Voulez-vous vraiment supprimer ce livre ?';

  @override
  String get aucuneCategorie => 'Aucune catégorie disponible';

  @override
  String get demandeEmpruntEnvoyee => 'Demande d\'emprunt envoyée !';

  @override
  String get erreurDemandeEmprunt => 'Erreur lors de la demande';

  @override
  String get aucunEmpruntAttente => 'Aucun emprunt pour le moment';

  @override
  String demandeDate(String date) {
    return 'Demande : $date';
  }

  @override
  String retourPrevu(String date) {
    return 'Retour prévu : $date';
  }

  @override
  String get modifierLivre => 'Modifier le livre';

  @override
  String get titreObligatoire => 'Titre *';

  @override
  String get auteurObligatoire => 'Auteur *';

  @override
  String get quantiteObligatoire => 'Quantité *';

  @override
  String livreNombre(int count) {
    return '$count livre(s)';
  }

  @override
  String get confirmerSuppressionUtilisateur =>
      'Voulez-vous vraiment supprimer cet utilisateur ?';

  @override
  String get aucunUtilisateur => 'Aucun utilisateur';

  @override
  String get queVoulezVousFaire => 'Que voulez-vous faire ?';

  @override
  String get catalogue => 'Catalogue';

  @override
  String get dispoAbbreviation => 'Dispo';

  @override
  String get indispoAbbreviation => 'Indispo';

  @override
  String get demanderEmprunt => 'Demander emprunt';

  @override
  String get statutRetourne => 'Retourné';

  @override
  String get statutRefuse => 'Refusé';

  @override
  String get statutConfirme => 'Confirmé';
}
