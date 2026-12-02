import 'dart:io';

void main(List<String> args) {
  /*
  Una empresa de bienes raíces ofrece casas de interés social, bajo las siguientes condiciones: Si los ingresos del
  comprador son mayores o iguales a $800000 la cuota inicial será del 15% del costo de la casa y el resto se
  distribuirá en pagos mensuales, a pagar en diez años. Si los ingresos del comprador son inferiores a de $800000
  la cuota inicial será del 30% del costo de la casa y el resto se distribuirá en pagos mensuales a pagar en 7 años.
  La empresa quiere saber cuanto debe pagar un comprador por concepto de cuota inicial y cuanto por cada
  pago mensual ingresando el valor de la casa.
  */

  int meses;
  double ingresos, costoCasa, cuotaInicial, saldoRestante, pagoMensual;
  String teclado;

  // 2. ENTRADA
  print("Ingrese los ingresos del comprador");
  teclado = stdin.readLineSync() ?? "";
  ingresos = double.parse(teclado);

  print("Ingrese el valor de la casa");
  teclado = stdin.readLineSync() ?? "";
  costoCasa = double.parse(teclado);

  // 3. PROCESO
  if (ingresos >= 800000) {
    cuotaInicial = costoCasa * 0.15;
    saldoRestante = costoCasa - cuotaInicial;
    meses = 10 * 12; 
    pagoMensual = saldoRestante / meses;
  } else {
    cuotaInicial = costoCasa * 0.30;
    saldoRestante = costoCasa - cuotaInicial;
    meses = 7 * 12; 
    pagoMensual = saldoRestante / meses;
  }

  // 4. SALIDA
  print("La cuota inicial a pagar es: \$$cuotaInicial");
  print("El valor de cada pago mensual es: \$$pagoMensual");
}