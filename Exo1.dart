
void main() {
  var Nbr = [4,2,8,6,5,8,3,8,2,8,8,8];
  nbrFrequent(Nbr);
}

void nbrFrequent(List<int> list) {
  int n = list.length;

  int maxCount = 0;
  int nbrFrequent = list[0];

  for (int i = 0; i < n; i++) {
    int count = 1; 

    for (int j = i + 1; j < n; j++) {
      if (list[i] == list[j]) {
        count+=1;
      }
    } 

     if (count > maxCount) {
      maxCount = count;
      nbrFrequent = list[i];
    }
    
  }

  print("Le nombre le plus fréquent est $nbrFrequent avec $maxCount répétitions.");
  
}
