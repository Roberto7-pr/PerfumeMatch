
import '../models/perfume.dart';
import 'perfume_controller.dart';

class RecomendacionController {
  static double presupuestoMaximo(String presupuesto) {
    switch (presupuesto) {
      case 'Menos de \$500':
        return 500;
      case '\$500 - \$1,000':
        return 1000;
      case '\$1,000 - \$2,000':
        return 2000;
      case '\$2,000 - \$3,500':
        return 3500;
      case 'Más de \$3,500':
        return double.infinity;
      default:
        return double.infinity;
    }
  }

  static int calcularPuntos({
    required Perfume perfume,
    required String genero,
    required String aroma,
    required String ocasion,
    required String intensidad,
    required String clima,
    required String presupuesto,
  }) {
    int puntos = 0;

    // Género: 4 puntos
    if (perfume.genero == genero || perfume.genero == 'Unisex') {
      puntos += 4;
    } else if (genero == 'Unisex') {
      puntos += 1;
    }

    // Aroma: 5 puntos
    if (perfume.aroma == aroma) {
      puntos += 5;
    }

    // Ocasión: 3 puntos
    if (perfume.ocasion == ocasion) {
      puntos += 3;
    }

    // Intensidad: 2 puntos
    if (perfume.intensidad == intensidad) {
      puntos += 2;
    }

    // Clima: 2 puntos
    if (clima == 'Variable' || perfume.clima == 'Variable') {
      puntos += 2;
    } else if (perfume.clima == clima) {
      puntos += 2;
    }

    // Presupuesto: 4 puntos
    if (perfume.precio <= presupuestoMaximo(presupuesto)) {
      puntos += 4;
    } else {
      puntos -= 1;
    }

    return puntos;
  }

  static int calcularPorcentaje({
    required Perfume perfume,
    required String genero,
    required String aroma,
    required String ocasion,
    required String intensidad,
    required String clima,
    required String presupuesto,
  }) {
    final puntos = calcularPuntos(
      perfume: perfume,
      genero: genero,
      aroma: aroma,
      ocasion: ocasion,
      intensidad: intensidad,
      clima: clima,
      presupuesto: presupuesto,
    );

    final porcentaje = (puntos / 20 * 100).round();

    return porcentaje.clamp(0, 100);
  }

  static List<Perfume> recomendar({
    required String genero,
    required String aroma,
    required String ocasion,
    required String intensidad,
    required String clima,
    required String presupuesto,
  }) {
    final List<Map<String, dynamic>> resultados = [];

    for (final perfume in PerfumeController.catalogo) {
      final puntos = calcularPuntos(
        perfume: perfume,
        genero: genero,
        aroma: aroma,
        ocasion: ocasion,
        intensidad: intensidad,
        clima: clima,
        presupuesto: presupuesto,
      );

      resultados.add({
        'perfume': perfume,
        'puntos': puntos,
      });
    }

    resultados.sort((a, b) {
      final comparacion = b['puntos'].compareTo(a['puntos']);

      if (comparacion != 0) {
        return comparacion;
      }

      return (a['perfume'] as Perfume)
          .precio
          .compareTo((b['perfume'] as Perfume).precio);
    });

    return resultados
        .take(5)
        .map((resultado) => resultado['perfume'] as Perfume)
        .toList();
  }
}
