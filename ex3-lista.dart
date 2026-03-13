import 'dart:io';

void main() {
  List<int> list1 = [];
  List<int> list2 = [];

  int value;

  print("Digite números para a primeira lista (0 para parar):");
  while (true) {
    value = int.parse(stdin.readLineSync()!);
    if (value == 0) break;
    list1.add(value);
  }

  print("\nDigite números para a segunda lista (0 para parar):");
  while (true) {
    value = int.parse(stdin.readLineSync()!);
    if (value == 0) break;
    list2.add(value);
  }

  print("\nAo comparar a lista nota-se que...");

  if (list1.length > list2.length) {
    print("A primeira lista é maior que a segunda.");
  } else if (list1.length < list2.length) {
    print("A primeira lista é menor que a segunda.");
  } else {
    print("As listas têm o mesmo tamanho.");

    list1.sort();
    list2.sort();

    bool isEqual = true;

    for (int i = 0; i < list1.length; i++) {
      if (list1[i] != list2[i]) {
        isEqual = false;
        break;
      }
    }

    if (isEqual) {
      print("\nAs listas são idênticas.");
    } else {
      print("\nAs listas não são idênticas.");
    }
  }
}