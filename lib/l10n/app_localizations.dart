import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bibliothèque'**
  String get appTitle;

  /// No description provided for @connexion.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get connexion;

  /// No description provided for @inscription.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get inscription;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @motDePasse.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get motDePasse;

  /// No description provided for @nom.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get nom;

  /// No description provided for @pasDeCompte.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? S\'inscrire'**
  String get pasDeCompte;

  /// No description provided for @dejaunCompte.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ? Se connecter'**
  String get dejaunCompte;

  /// No description provided for @accueil.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get accueil;

  /// No description provided for @livres.
  ///
  /// In fr, this message translates to:
  /// **'Livres'**
  String get livres;

  /// No description provided for @reservations.
  ///
  /// In fr, this message translates to:
  /// **'Réservations'**
  String get reservations;

  /// No description provided for @dons.
  ///
  /// In fr, this message translates to:
  /// **'Don'**
  String get dons;

  /// No description provided for @administration.
  ///
  /// In fr, this message translates to:
  /// **'Administration'**
  String get administration;

  /// No description provided for @dashboard.
  ///
  /// In fr, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @emprunts.
  ///
  /// In fr, this message translates to:
  /// **'Emprunts'**
  String get emprunts;

  /// No description provided for @utilisateurs.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs'**
  String get utilisateurs;

  /// No description provided for @rechercher.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un livre...'**
  String get rechercher;

  /// No description provided for @disponible.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get disponible;

  /// No description provided for @indisponible.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get indisponible;

  /// No description provided for @ajouter.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get ajouter;

  /// No description provided for @modifier.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get modifier;

  /// No description provided for @supprimer.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get supprimer;

  /// No description provided for @annuler.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get annuler;

  /// No description provided for @confirmer.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmer;

  /// No description provided for @accepter.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get accepter;

  /// No description provided for @refuser.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get refuser;

  /// No description provided for @bienvenue.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue !'**
  String get bienvenue;

  /// No description provided for @aucunLivre.
  ///
  /// In fr, this message translates to:
  /// **'Aucun livre disponible'**
  String get aucunLivre;

  /// No description provided for @aucunEmprunt.
  ///
  /// In fr, this message translates to:
  /// **'Aucun emprunt'**
  String get aucunEmprunt;

  /// No description provided for @aucuneReservation.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réservation'**
  String get aucuneReservation;

  /// No description provided for @aucunDon.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande de don'**
  String get aucunDon;

  /// No description provided for @envoyerDemande.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get envoyerDemande;

  /// No description provided for @nouvelleReservation.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle réservation'**
  String get nouvelleReservation;

  /// No description provided for @ajouterLivre.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un livre'**
  String get ajouterLivre;

  /// No description provided for @titre.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get titre;

  /// No description provided for @auteur.
  ///
  /// In fr, this message translates to:
  /// **'Auteur'**
  String get auteur;

  /// No description provided for @categorie.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get categorie;

  /// No description provided for @description.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @quantite.
  ///
  /// In fr, this message translates to:
  /// **'Quantité'**
  String get quantite;

  /// No description provided for @deconnexion.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get deconnexion;

  /// No description provided for @langue.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get langue;

  /// No description provided for @mesEmprunts.
  ///
  /// In fr, this message translates to:
  /// **'Mes emprunts'**
  String get mesEmprunts;

  /// No description provided for @remplirChamps.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez remplir tous les champs'**
  String get remplirChamps;

  /// No description provided for @inscriptionReussie.
  ///
  /// In fr, this message translates to:
  /// **'Inscription réussie ! Connectez-vous.'**
  String get inscriptionReussie;

  /// No description provided for @erreurInscription.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'inscription'**
  String get erreurInscription;

  /// No description provided for @erreurConnexion.
  ///
  /// In fr, this message translates to:
  /// **'Email ou mot de passe incorrect'**
  String get erreurConnexion;

  /// No description provided for @creerCompte.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get creerCompte;

  /// No description provided for @monProfil.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get monProfil;

  /// No description provided for @profilMisAJour.
  ///
  /// In fr, this message translates to:
  /// **'Profil mis à jour avec succès !'**
  String get profilMisAJour;

  /// No description provided for @erreurMiseAJour.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la mise à jour'**
  String get erreurMiseAJour;

  /// No description provided for @sauvegarder.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarder'**
  String get sauvegarder;

  /// No description provided for @seDeconnecter.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get seDeconnecter;

  /// No description provided for @enAttente.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get enAttente;

  /// No description provided for @confirmes.
  ///
  /// In fr, this message translates to:
  /// **'Confirmés'**
  String get confirmes;

  /// No description provided for @tableauDeBord.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord'**
  String get tableauDeBord;

  /// No description provided for @empruntConfirme.
  ///
  /// In fr, this message translates to:
  /// **'Emprunt confirmé !'**
  String get empruntConfirme;

  /// No description provided for @empruntRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Emprunt refusé !'**
  String get empruntRefuse;

  /// No description provided for @retourEnregistre.
  ///
  /// In fr, this message translates to:
  /// **'Retour enregistré !'**
  String get retourEnregistre;

  /// No description provided for @marquerRetourne.
  ///
  /// In fr, this message translates to:
  /// **'Marquer retourné'**
  String get marquerRetourne;

  /// No description provided for @confirmerSuppressionLivre.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la suppression'**
  String get confirmerSuppressionLivre;

  /// No description provided for @voulezVousSupprimerLivre.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer ce livre ?'**
  String get voulezVousSupprimerLivre;

  /// No description provided for @aucuneCategorie.
  ///
  /// In fr, this message translates to:
  /// **'Aucune catégorie disponible'**
  String get aucuneCategorie;

  /// No description provided for @demandeEmpruntEnvoyee.
  ///
  /// In fr, this message translates to:
  /// **'Demande d\'emprunt envoyée !'**
  String get demandeEmpruntEnvoyee;

  /// No description provided for @erreurDemandeEmprunt.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la demande'**
  String get erreurDemandeEmprunt;

  /// No description provided for @aucunEmpruntAttente.
  ///
  /// In fr, this message translates to:
  /// **'Aucun emprunt pour le moment'**
  String get aucunEmpruntAttente;

  /// No description provided for @demandeDate.
  ///
  /// In fr, this message translates to:
  /// **'Demande : {date}'**
  String demandeDate(String date);

  /// No description provided for @retourPrevu.
  ///
  /// In fr, this message translates to:
  /// **'Retour prévu : {date}'**
  String retourPrevu(String date);

  /// No description provided for @modifierLivre.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le livre'**
  String get modifierLivre;

  /// No description provided for @titreObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Titre *'**
  String get titreObligatoire;

  /// No description provided for @auteurObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Auteur *'**
  String get auteurObligatoire;

  /// No description provided for @quantiteObligatoire.
  ///
  /// In fr, this message translates to:
  /// **'Quantité *'**
  String get quantiteObligatoire;

  /// No description provided for @livreNombre.
  ///
  /// In fr, this message translates to:
  /// **'{count} livre(s)'**
  String livreNombre(int count);

  /// No description provided for @confirmerSuppressionUtilisateur.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer cet utilisateur ?'**
  String get confirmerSuppressionUtilisateur;

  /// No description provided for @aucunUtilisateur.
  ///
  /// In fr, this message translates to:
  /// **'Aucun utilisateur'**
  String get aucunUtilisateur;

  /// No description provided for @queVoulezVousFaire.
  ///
  /// In fr, this message translates to:
  /// **'Que voulez-vous faire ?'**
  String get queVoulezVousFaire;

  /// No description provided for @catalogue.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue'**
  String get catalogue;

  /// No description provided for @dispoAbbreviation.
  ///
  /// In fr, this message translates to:
  /// **'Dispo'**
  String get dispoAbbreviation;

  /// No description provided for @indispoAbbreviation.
  ///
  /// In fr, this message translates to:
  /// **'Indispo'**
  String get indispoAbbreviation;

  /// No description provided for @demanderEmprunt.
  ///
  /// In fr, this message translates to:
  /// **'Demander emprunt'**
  String get demanderEmprunt;

  /// No description provided for @statutRetourne.
  ///
  /// In fr, this message translates to:
  /// **'Retourné'**
  String get statutRetourne;

  /// No description provided for @statutRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get statutRefuse;

  /// No description provided for @statutConfirme.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get statutConfirme;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
