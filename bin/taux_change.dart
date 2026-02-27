import 'dart:io';

import 'package:taux_change/taux_change.dart';

void main() async {
  print("PROGRAMME TAUX DE CHANGE");
  stdout.write("Entrez la devise de base: ");
  String base = stdin.readLineSync() ?? "";
  final devises = await obtenirDevise(base);
  for (final devise in devises) {
    print(devise);
  }
  return;
}
