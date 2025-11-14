class Compte {
  final String numeroCompte;
  double _solde;

  Compte(this.numeroCompte) : _solde = 0.0;

  String get solde => "${_solde.toStringAsFixed(2)} \$";

  void depot(double montant) {
    if (montant > 0) {
      _solde += montant;
    }
  }
}

// Programme principal
void main() {
  var c = Compte("C123");

  c.depot(150);
  print("Solde après dépôt : ${c.solde}");
}
