import 'dart:io';

void main(List<String> args) {
/*
Una compañía de seguros esta abriendo un depto. de finanzas y estableció un programa para captar
clientes, que consiste en lo siguiente: Si el monto por el que se efectúa la fianza es menor que $50
000 la cuota a pagar será por el 3% del monto, y si el monto es mayor que $50 000 la cuota a pagar
será el 2% del monto. La compañia desea determinar cual será la cuota que debe pagar un cliente.
*/

// 1. DEFINIR VARIABLES
  int montoFianza, cuota;
  double porcentaje;
  String teclado = "";

  // 2. ENTRADA
  print("Ingrese el monto de la fianza");
  teclado = stdin.readLineSync() ?? "";
  montoFianza = int.parse(teclado);

  // 3. PROCESO
  porcentaje = 0.02;
  if (montoFianza < 50000) {
    porcentaje = 0.03;
  }

  cuota = (montoFianza * porcentaje).round();

  // 4. SALIDA
  print("La cuota que debe pagar el cliente es: $cuota");
}