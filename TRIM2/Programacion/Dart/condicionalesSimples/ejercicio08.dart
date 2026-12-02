import 'dart:io';

void main(List<String> args) {
  /*
  Dada la duración en minutos de una llamada calcular el costo, considerando:
• Hasta tres minutos el costo es 600
• Por encima de tres minutos es 600 más 150 por cada minuto adicional a los tres primeros.
  */

  // 1. DEFINIR VARIABLES
  int minutos, minutosAdicionales, costo;
  String teclado = "";

  // 2. ENTRADA
  print("Ingrese la duracion de la llamada en minutos");
  teclado = stdin.readLineSync() ?? "";
  minutos = int.parse(teclado);

  // 3. PROCESO
  costo = 600;
  if (minutos > 3) {
    minutosAdicionales = minutos - 3;
    costo = 600 + (minutosAdicionales * 150);
  }

  // 4. SALIDA
  print("El costo total de la llamada es: $costo");
}