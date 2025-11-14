class Compte {
  final String numeroCompte;
  double _solde;

  Compte(this.numeroCompte) : _solde = 0.0;

  String get solde => "${_solde.toStringAsFixed(2)} \$";

  // Méthode depot
  void depot(double montant) {
    if (montant > 0) {
      _solde += montant;
    }
  }
}
