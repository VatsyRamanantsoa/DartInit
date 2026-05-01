import 'dart:io';

// Fonction qui retourne les paires
List<List<int>> trouverPaires(List<int> liste, int sum) {
  List<int> vus = [];
  List<List<int>> resultat = [];

  int i, j;
  int complement;
  bool trouve;

  for (i = 0; i < liste.length; i++) {
    complement = sum - liste[i];
    trouve = false;

    // Recherche manuelle
    for (j = 0; j < vus.length; j++) {
      if (vus[j] == complement) {
        trouve = true;
      }
    }

    if (trouve == true) {
      resultat.add([complement, liste[i]]);
    }

    
    vus.add(liste[i]);
  }

  return resultat;
}

void main() {
  List<int> liste = [2, 4, 6, 3, 1, 5];
  int sum = 7;

  List<List<int>> resultat = trouverPaires(liste, sum);

  
 print(resultat);
}
