class Tache {
  static int nombreTotal = 0;
  String description;

  Tache(this.description) {
    nombreTotal++;
  }
}

void main() {
  Tache t1 = Tache("Première tâche");
  Tache t2 = Tache("Deuxième tâche");
  Tache t3 = Tache("Troisième tâche");

  print("Total de tâches créées : ${Tache.nombreTotal}");
}
