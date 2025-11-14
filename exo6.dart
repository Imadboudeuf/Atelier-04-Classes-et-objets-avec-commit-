abstract class Connectable {
  void connecter(String utilisateur);
  void deconnecter();
}

class ServeurAPI implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("ServeurAPI : Connexion  pour $utilisateur");
  }

  @override
  void deconnecter() {
    print("ServeurAPI : Déconnexion réussie.");
  }
}

class BaseDeDonnees implements Connectable {
  @override
  void connecter(String utilisateur) {
    print("BaseDeDonnees : Connexion ouverte pour $utilisateur");
  }

  @override
  void deconnecter() {
    print("BaseDeDonnees : Connexion fermée.");
  }
}

void main() {
  var api = ServeurAPI();
  var db = BaseDeDonnees();

  List<Connectable> services = [api, db];

  for (var s in services) {
    s.connecter("Hocine");
    s.deconnecter();
  }
}
