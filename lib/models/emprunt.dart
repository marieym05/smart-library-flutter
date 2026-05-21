import 'utilisateur.dart';
import 'livre.dart';

class Emprunt {
  final int? id;
  final Utilisateur utilisateur;
  final Livre livre;
  final String? loanDate;
  final String? returnDate;
  final String status;

  Emprunt({
    this.id,
    required this.utilisateur,
    required this.livre,
    this.loanDate,
    this.returnDate,
    required this.status,
  });

  factory Emprunt.fromJson(Map<String, dynamic> json) {
    return Emprunt(
      id: json['id'],
      utilisateur: Utilisateur.fromJson(json['utilisateur']),
      livre: Livre.fromJson(json['livre']),
      loanDate: json['loanDate'],
      returnDate: json['returnDate'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'utilisateur': utilisateur.toJson(),
      'livre': livre.toJson(),
      'loanDate': loanDate,
      'returnDate': returnDate,
      'status': status,
    };
  }
}