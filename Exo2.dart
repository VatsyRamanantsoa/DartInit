void main() {
  String str = "AbC123\$deF45!";
  print(transform(str));
}

String transform(String str) {
  List<String> chars = str.split('');
  List<String> digits = [];

  // 1. Récupérer les chiffres
  for (int i = 0; i < chars.length; i++) {
    if (chars[i].codeUnitAt(0) >= 48 && chars[i].codeUnitAt(0) <= 57) {
      digits.add(chars[i]);
    }
  }

  // 2. Inverser les chiffres (manuel)
  List<String> reversedDigits = [];
  for (int i = digits.length - 1; i >= 0; i--) {
    reversedDigits.add(digits[i]);
  }

  int indexDigit = 0;
  String result = "";

  // 3. Construire le résultat
  for (int i = 0; i < chars.length; i++) {
    int code = chars[i].codeUnitAt(0);

    // lettre minuscule
    if (code >= 97 && code <= 122) {
      result += String.fromCharCode(code - 32);
    }
    // lettre majuscule
    else if (code >= 65 && code <= 90) {
      result += String.fromCharCode(code + 32);
    }
    // chiffre
    else if (code >= 48 && code <= 57) {
      result += reversedDigits[indexDigit];
      indexDigit++;
    }
    // caractère spécial
    else {
      result += chars[i];
    }
  }

  return result;
}
