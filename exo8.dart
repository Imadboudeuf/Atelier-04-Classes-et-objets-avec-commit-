class Livre {
  static int totalLivres = 0;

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

class Roman extends Livre {
  String genre;

  Roman(String titre, String auteur, this.genre) : super(titre, auteur);

  void afficherGenre() {
    print("Genre : $genre");
  }
}

void main() {
  var r1 = Roman("رجال في الشمس", "غسان كنفاني", "رواية سياسية");
  var r2 = Roman("اللص والكلاب", "نجيب محفوظ", "دراما واقعية");
  var r3 = Roman("الخبز الحافي", "محمد شكري", "سيرة ذاتية");

  r1.afficherInfos();
  r1.afficherGenre();

  r2.afficherInfos();
  r2.afficherGenre();

  r3.afficherInfos();
  r3.afficherGenre();

  Livre.afficherTotal();
}
