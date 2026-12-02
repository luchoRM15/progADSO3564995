import 'dart:io';

void main(List<String> args) {
/*
Un cliente ordena cierta cantidad de brochas de cerda y rodillos; las brochas de cerda tienen un 20% de
descuento y los rodillos un 15% de descuento. Los datos que se tienen por cada tipo de artículo son: la cantidad
pedida y el precio unitario. Además, si se paga de contado todo tiene un descuento del 7%. Elaborar un
programa que calcule y muestre en pantalla el costo total de la orden, tanto para el pago de contado como
para el caso de pago de crédito. Para el caso de pago de contado el usuario ingresa 1, para pago a crédito el
usuario ingresa 2.
*/

// 1. DEFINICION VARIABLES
  int cantBrochas, cantRodillos, tipoPago;
  double precioBrocha, precioRodillo;
  double subtotalBrochas, descBrochas, netBrochas;
  double subtotalRodillos, descRodillos, netRodillos;
  double totalCredito, descContado, totalContado;
  String teclado;

  // 2. ENTRADA
  print("Ingrese la cantidad de brochas de cerda");
  teclado = stdin.readLineSync() ?? "";
  cantBrochas = int.parse(teclado);

  print("Ingrese el precio unitario de cada brocha");
  teclado = stdin.readLineSync() ?? "";
  precioBrocha = double.parse(teclado);

  print("Ingrese la cantidad de rodillos");
  teclado = stdin.readLineSync() ?? "";
  cantRodillos = int.parse(teclado);

  print("Ingrese el precio unitario de cada rodillo");
  teclado = stdin.readLineSync() ?? "";
  precioRodillo = double.parse(teclado);

  print("Ingrese el tipo de pago (1 = Contado, 2 = Credito)");
  teclado = stdin.readLineSync() ?? "";
  tipoPago = int.parse(teclado);

  // 3. PROCESO
  subtotalBrochas = cantBrochas * precioBrocha;
  descBrochas = subtotalBrochas * 0.20;
  netBrochas = subtotalBrochas - descBrochas;

  subtotalRodillos = cantRodillos * precioRodillo;
  descRodillos = subtotalRodillos * 0.15;
  netRodillos = subtotalRodillos - descRodillos;

  totalCredito = netBrochas + netRodillos;

  if (tipoPago == 1) {
    descContado = totalCredito * 0.07;
    totalContado = totalCredito - descContado;
  } else {
    descContado = 0;
    totalContado = totalCredito;
  }

  // 4. SALIDA
  print("Costo total de la orden a credito: \$$totalCredito");
  print("Costo total de la orden de contado (con 7% adicional): \$$totalContado");
}