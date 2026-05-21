class Livre {
  final int? id;
  final String titre;
  final String auteur;
  final String? categorie;
  final String? description;
  final int quantite;
  final bool disponible;

  Livre({
    this.id,
    required this.titre,
    required this.auteur,
    this.categorie,
    this.description,
    required this.quantite,
    required this.disponible,
  });

  factory Livre.fromJson(Map<String, dynamic> json) {
    return Livre(
      id: json['id'],
      titre: json['titre'],
      auteur: json['auteur'],
      categorie: json['categorie'],
      description: json['description'],
      quantite: json['quantite'],
      disponible: json['disponible'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'auteur': auteur,
      'categorie': categorie,
      'description': description,
      'quantite': quantite,
      'disponible': disponible,
    };
  }
}