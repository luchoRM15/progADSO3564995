import 'dart:io';

void main(List<String> args) {
/*
  El gobierno colombiano desea reforestar un bosque que mide determinado número de hectáreas. Si la
superficie del terreno excede a 1 millón de metros cuadrados, entonces decidirá sembrar de la sig. manera:

Porcentaje de la superficie del bosque Tipo de árbol
70% Pino
20% Roble
10% Cedro

Si la superficie del terreno es menor o igual a un millón de metros cuadrados, entonces decidirá sembrar de la
sig. manera:

Porcentaje de la superficie del bosque Tipo de árbol
50% Pino
30% Roble
20% Cedro

El gobierno desea saber el numero de pinos, robles y cedros que tendrá que sembrar en el bosque, si se sabe
que en 10 metros cuadrados caben 8 pinos, en 15 metros cuadrados caben 15 robles y en 18 metros cuadrados
caben 10 cedros. También se sabe que una hectárea equivale a 10 mil metros cuadrados.
*/

// 1. DEFINICION VARIABLES
  int numPinos, numRobles, numCedros;
  double hectareas, metrosCuadrados;
  double porcPino, porcRoble, porcCedro;
  double areaPino, areaRoble, areaCedro;
  String teclado;

  // 2. ENTRADA
  print("Ingrese el numero de hectareas del bosque");
  teclado = stdin.readLineSync() ?? "";
  hectareas = double.parse(teclado);

  // 3. PROCESO
  metrosCuadrados = hectareas * 10000;

  if (metrosCuadrados > 1000000) {
    porcPino = 0.70;
    porcRoble = 0.20;
    porcCedro = 0.10;
  } else {
    porcPino = 0.50;
    porcRoble = 0.30;
    porcCedro = 0.20;
  }

  areaPino = metrosCuadrados * porcPino;
  areaRoble = metrosCuadrados * porcRoble;
  areaCedro = metrosCuadrados * porcCedro;

  numPinos = ((areaPino / 10) * 8).round();
  numRobles = ((areaRoble / 15) * 15).round();
  numCedros = ((areaCedro / 18) * 10).round();

  // 4. SALIDA
  print("Superficie total en metros cuadrados: $metrosCuadrados");
  print("Numero de pinos a sembrar: $numPinos");
  print("Numero de robles a sembrar: $numRobles");
  print("Numero de cedros a sembrar: $numCedros");
}