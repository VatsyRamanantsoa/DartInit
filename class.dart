// FONCTION PRINCIPALE ---
void main() {
  var maBiblio = Bibliotheque();
  var ad1 = Adherent("Adriano","carlo", 3);
  var fdm1 = FemmeDeMenage("Madame", " Rosa", "Rayon Sciences");
  maBiblio.ajouterPersonne(ad1);
  maBiblio.ajouterPersonne(fdm1);
  maBiblio.afficherToutLeMonde();
}

//liste des classes utilisées dans la bibliothèque
class Livre {
  String titre;
  String auteur;
  Livre (this.titre , this.auteur);
}


class Personne {
  String nom;
  String prenom;
  Personne(this.nom , this.prenom );
  void sePresenter() {
    print("Mon nom : $nom");
    print("Mon prenom : $prenom");
  }
}

class Adherent extends Personne {
  int nbLivres = 0;

  Adherent(String nom, String prenom, this.nbLivres) : super(nom,prenom);

  @override
  void sePresenter() {
    print("Adhérent : $nom $prenom, a emprunté $nbLivres livre(s).");
  }
}

class FemmeDeMenage extends Personne {
  String zone;

  FemmeDeMenage(String nom,String prenom, this.zone) : super(nom,prenom);

  // POLYMORPHISME
  @override
  void sePresenter() {
    print("Personnel : $nom $prenom, nettoye : $zone.");
  }
}

// LA GESTION (Bibliothèque) 

class Bibliotheque {
  List<Livre> livres = [];
  List<Personne> gens = []; // Liste de Personnes (peut contenir Adhérents ET Femmes de ménage)

  void ajouterPersonne(Personne p) {
    gens.add(p);
  }

  void afficherToutLeMonde() {
    print("LA BIBLIOTHÈQUE");
    for (var p in gens) {
      p.sePresenter(); 
    }
  }
}
/*extend heritage */
/*@override pour dire que l'enfant va redefinir la methode du parent */
