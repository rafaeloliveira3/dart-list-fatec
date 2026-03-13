import 'dart:io';

void main() {
  List<int> numbers = [];
  Map<int, int> counter = {};

  print("Digite 10 números inteiros:");

  for (int i = 0; i < 10; i++) {
    int num = int.parse(stdin.readLineSync()!);
    numbers.add(num);

    if (counter.containsKey(num)) {
      counter[num] = counter[num]! + 1;
    } else {
      counter[num] = 1;
    }
  }

  print("\nValores repetidos:");

  counter.forEach((number, quantity) {
    if (quantity > 1) {
      print("O número $number apareceu $quantity vezes");
    }
  });
}