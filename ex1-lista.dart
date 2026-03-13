import 'dart:io';

void main() {
  print("Digite uma data no formato dd/MM/aaaa:");
  String? date = stdin.readLineSync();

  if (date == null || date.isEmpty) {
    print("Data inválida. Tente Novamente");
    return;
  }

  List<String> splittedDate = date.split("/");

  if (splittedDate.length != 3) {
    print("Formato de data inválido. Tente Novamente (dd/MM/aaaa)");
    return;
  }

  int day = int.parse(splittedDate[0]);
  int month = int.parse(splittedDate[1]);
  int year = int.parse(splittedDate[2]);

  List<String> months = [
    "Janeiro",
    "Fevereiro",
    "Março",
    "Abril",
    "Maio",
    "Junho",
    "Julho",
    "Agosto",
    "Setembro",
    "Outubro",
    "Novembro",
    "Dezembro"
  ];

  if (month < 1 || month > 12) {
    print("Mês inválido.");
    return;
  }

  print("$day de ${months[month - 1]} de $year");
}