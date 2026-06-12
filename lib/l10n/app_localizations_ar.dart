// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'المكتبة';

  @override
  String get connexion => 'تسجيل الدخول';

  @override
  String get inscription => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get motDePasse => 'كلمة المرور';

  @override
  String get nom => 'الاسم الكامل';

  @override
  String get pasDeCompte => 'ليس لديك حساب؟ سجل الآن';

  @override
  String get dejaunCompte => 'لديك حساب؟ سجل الدخول';

  @override
  String get accueil => 'الرئيسية';

  @override
  String get livres => 'الكتب';

  @override
  String get reservations => 'الحجوزات';

  @override
  String get dons => 'التبرع';

  @override
  String get administration => 'الإدارة';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get emprunts => 'الاستعارات';

  @override
  String get utilisateurs => 'المستخدمون';

  @override
  String get rechercher => 'ابحث عن كتاب...';

  @override
  String get disponible => 'متاح';

  @override
  String get indisponible => 'غير متاح';

  @override
  String get ajouter => 'إضافة';

  @override
  String get modifier => 'تعديل';

  @override
  String get supprimer => 'حذف';

  @override
  String get annuler => 'إلغاء';

  @override
  String get confirmer => 'تأكيد';

  @override
  String get accepter => 'قبول';

  @override
  String get refuser => 'رفض';

  @override
  String get bienvenue => 'مرحباً !';

  @override
  String get aucunLivre => 'لا توجد كتب متاحة';

  @override
  String get aucunEmprunt => 'لا توجد استعارات';

  @override
  String get aucuneReservation => 'لا توجد حجوزات';

  @override
  String get aucunDon => 'لا توجد طلبات تبرع';

  @override
  String get envoyerDemande => 'إرسال الطلب';

  @override
  String get nouvelleReservation => 'حجز جديد';

  @override
  String get ajouterLivre => 'إضافة كتاب';

  @override
  String get titre => 'العنوان';

  @override
  String get auteur => 'المؤلف';

  @override
  String get categorie => 'الفئة';

  @override
  String get description => 'الوصف';

  @override
  String get quantite => 'الكمية';

  @override
  String get deconnexion => 'تسجيل الخروج';

  @override
  String get langue => 'اللغة';

  @override
  String get mesEmprunts => 'Mes emprunts';

  @override
  String get remplirChamps => 'يرجى ملء جميع الحقول';

  @override
  String get inscriptionReussie => 'تم التسجيل بنجاح! سجل دخولك.';

  @override
  String get erreurInscription => 'خطأ أثناء التسجيل';

  @override
  String get erreurConnexion => 'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get creerCompte => 'إنشاء حساب';

  @override
  String get monProfil => 'ملفي الشخصي';

  @override
  String get profilMisAJour => 'تم تحديث الملف الشخصي بنجاح!';

  @override
  String get erreurMiseAJour => 'خطأ أثناء التحديث';

  @override
  String get sauvegarder => 'حفظ';

  @override
  String get seDeconnecter => 'تسجيل الخروج';

  @override
  String get enAttente => 'في الانتظار';

  @override
  String get confirmes => 'مؤكدة';

  @override
  String get tableauDeBord => 'لوحة التحكم';

  @override
  String get empruntConfirme => 'تم تأكيد الاستعارة!';

  @override
  String get empruntRefuse => 'تم رفض الاستعارة!';

  @override
  String get retourEnregistre => 'تم تسجيل الإرجاع!';

  @override
  String get marquerRetourne => 'تحديد كمرجع';

  @override
  String get confirmerSuppressionLivre => 'تأكيد الحذف';

  @override
  String get voulezVousSupprimerLivre => 'هل تريد حقًا حذف هذا الكتاب؟';

  @override
  String get aucuneCategorie => 'لا توجد فئات متاحة';

  @override
  String get demandeEmpruntEnvoyee => 'تم إرسال طلب الاستعارة!';

  @override
  String get erreurDemandeEmprunt => 'خطأ أثناء إرسال الطلب';

  @override
  String get aucunEmpruntAttente => 'لا توجد استعارات حالياً';

  @override
  String demandeDate(String date) {
    return 'الطلب: $date';
  }

  @override
  String retourPrevu(String date) {
    return 'الإرجاع المتوقع: $date';
  }

  @override
  String get modifierLivre => 'تعديل الكتاب';

  @override
  String get titreObligatoire => 'العنوان *';

  @override
  String get auteurObligatoire => 'المؤلف *';

  @override
  String get quantiteObligatoire => 'الكمية *';

  @override
  String livreNombre(int count) {
    return '$count كتاب';
  }

  @override
  String get confirmerSuppressionUtilisateur =>
      'هل تريد حقًا حذف هذا المستخدم؟';

  @override
  String get aucunUtilisateur => 'لا يوجد مستخدمون';

  @override
  String get queVoulezVousFaire => 'ماذا تريد أن تفعل؟';

  @override
  String get catalogue => 'الكتالوج';

  @override
  String get dispoAbbreviation => 'متاح';

  @override
  String get indispoAbbreviation => 'غير متاح';

  @override
  String get demanderEmprunt => 'طلب استعارة';

  @override
  String get statutRetourne => 'تم إرجاعه';

  @override
  String get statutRefuse => 'مرفوض';

  @override
  String get statutConfirme => 'مؤكد';
}
