class Livre {
  // Propriété statique pour compter le nombre de livres créés
  static int totalLivres = 0;

  // Attributs
  String titre;
  String auteur;
  int _pages = 200;

  int get pages => _pages;

  Livre(this.titre, this.auteur) {
    totalLivres++;
  }

  void afficherInfos() {
    print("Titre : $titre, Auteur : $auteur, Pages : $pages");
  }

  static void afficherTotal() {
    print("Nombre total de livres : $totalLivres");
  }
}

void main() {
  var livre1 = Livre("ألف ليلة وليلة", "غير معروف");
  var livre2 = Livre("رجال في الشمس", "غسان كنفاني");
  var livre3 = Livre("الخبز الحافي", "محمد شكري");

  livre1.afficherInfos();
  livre2.afficherInfos();
  livre3.afficherInfos();

  Livre.afficherTotal();
}
