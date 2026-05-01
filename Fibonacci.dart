import 'dart:io';
void main(){
  int n=0;

  print("Veiller saisir n");
    n  = int.parse(stdin.readLineSync()!);

   

  int a = 0;
  int b = 1;


  print("Les $n premiers termes sont:");

  for (int i = 0 ;i< n ; i++) {
    print(a);

    int temp = a+b;

    a=b;
    b=temp;
  }







}

