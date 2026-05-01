void main() {
  List<int> list = [4, 2, 8, 6, 5];
  print(maxDifference(list));
}

int maxDifference(List<int> list) {
  int maxDiff = 0;
  int n = list.length;

  for (int i = 0; i < n  - 1; i++) {
    int diff = list[i + 1] - list[i];

    // valeur absolue sans fonction
    if (diff < 0) {
      diff = -diff;
    }

    if (diff > maxDiff) {
      maxDiff = diff;
    }
  }

  return maxDiff;
}
