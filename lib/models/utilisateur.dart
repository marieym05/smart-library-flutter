class Utilisateur {
  final int? id;
  final String nom;
  final String email;
  final String motDePasse;
  final String role;

  Utilisateur({
    this.id,
    required this.nom,
    required this.email,
    required this.motDePasse,
    required this.role,
  });

  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      id: json['id'],
      nom: json['nom'],
      email: json['email'],
      motDePasse: json['motDePasse'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'email': email,
      'motDePasse': motDePasse,
      'role': role,
    };
  }
}