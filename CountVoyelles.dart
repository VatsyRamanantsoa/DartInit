import 'dart:io';

void main() {
  
  print("Entrez une phrase :");
  String phrase = stdin.readLineSync()!.toLowerCase();

 
  List<String> voyelles = ['a', 'e', 'i', 'o', 'u', 'y'];

  int compteur = 0;

  
  for (int i = 0; i < phrase.length; i++) {
    if (voyelles.contains(phrase[i])) {
      compteur++;
    }
  }

  print("Le nombre de voyelles est : $compteur");
}
