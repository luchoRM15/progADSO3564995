import 'dart:io';

void main(List<String> args) {
  /*
  En un supermercado se hace una promoción, mediante la cual el cliente obtiene un descuento
  dependiendo de un número que se escoge al azar. Si el numero escogido es menor que 74 el
  descuento es del 15% sobre el total de la compra, si es mayor o igual a 74 el descuento es del 20%.
  Obtener cuánto dinero se le descuenta.
  */

  // 1. DEFINIR VARIABLES
  int totalCompra, numeroAzar, descuento;
  double porcentaje;
  String teclado = "";

  // 2. ENTRADA
  print("Ingrese el total de la compra");
  teclado = stdin.readLineSync() ?? "";
  totalCompra = int.parse(teclado);

  print("Ingrese el numero escogido al azar");
  teclado = stdin.readLineSync() ?? "";
  numeroAzar = int.parse(teclado);

  // 3. PROCESO
  porcentaje = 0.15;
  if (numeroAzar >= 74) {
    porcentaje = 0.20;
  }

  descuento = (totalCompra * porcentaje).round();

  // 4. SALIDA
  print("El dinero que se le descuenta es: $descuento");

}