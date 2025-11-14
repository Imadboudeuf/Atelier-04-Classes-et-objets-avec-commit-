abstract class Forme {
  double calculerAire();

  void afficherMessage() {
    print("Calcul de l'aire...");
  }
}

class Cercle extends Forme {
  final double rayon;

  Cercle(this.rayon);

  @override
  double calculerAire() {
    return 3.14 * rayon * rayon;
  }
}

class Rectangle extends Forme {
  final double largeur;
  final double longueur;

  Rectangle(this.largeur, this.longueur);

  @override
  double calculerAire() {
    return largeur * longueur;
  }
}

void main() {
  var c = Cercle(5);
  var r = Rectangle(4, 6);

  c.afficherMessage();
  print("Aire : ${c.calculerAire()}");

  r.afficherMessage();
  print("Aire : ${r.calculerAire()}");
}
