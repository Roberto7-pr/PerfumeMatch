
import 'package:flutter/material.dart';
import '../controllers/recomendacion_controller.dart';
import 'resultados.dart';

class Cuestionario extends StatefulWidget {
  const Cuestionario({super.key});

  @override
  State<Cuestionario> createState() => _CuestionarioState();
}

class _CuestionarioState extends State<Cuestionario> {
  String genero = 'Unisex';
  String aroma = 'Dulce';
  String clima = 'Cálido';
  String ocasion = 'Uso diario';
  String intensidad = 'Moderada';
  String edad = '18 - 25 años';
  String presupuesto = '\$500 - \$1,000';

  Widget crearPregunta(
    String titulo,
    String valor,
    List<String> opciones,
    Function(String?) alCambiar,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF29231C),
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: valor,
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: opciones.map((opcion) {
            return DropdownMenuItem<String>(
              value: opcion,
              child: Text(opcion),
            );
          }).toList(),
          onChanged: alCambiar,
        ),
        const SizedBox(height: 22),
      ],
    );
  }

  void buscarPerfume() {
    final recomendaciones = RecomendacionController.recomendar(
      genero: genero,
      aroma: aroma,
      ocasion: ocasion,
      intensidad: intensidad,
      clima: clima,
      presupuesto: presupuesto,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Resultados(
          perfumes: recomendaciones,
          genero: genero,
          aroma: aroma,
          ocasion: ocasion,
          intensidad: intensidad,
          clima: clima,
          presupuesto: presupuesto,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E8),
      appBar: AppBar(
        title: const Text('Encuentra tu perfume'),
        backgroundColor: const Color(0xFFF5F0E8),
        foregroundColor: const Color(0xFF29231C),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cuéntanos sobre tus gustos',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29231C),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Responde estas preguntas para encontrar una fragancia ideal para ti.',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF665D52),
              ),
            ),
            const SizedBox(height: 28),

            crearPregunta(
              '¿Qué tipo de perfume buscas?',
              genero,
              ['Masculino', 'Femenino', 'Unisex'],
              (valor) => setState(() => genero = valor!),
            ),

            crearPregunta(
              '¿Qué tipo de aroma prefieres?',
              aroma,
              [
                'Dulce',
                'Fresco',
                'Cítrico',
                'Floral',
                'Amaderado',
                'Especiado',
                'Acuático',
                'Avainillado',
              ],
              (valor) => setState(() => aroma = valor!),
            ),

            crearPregunta(
              '¿Cuál es tu edad?',
              edad,
              [
                'Menos de 18 años',
                '18 - 25 años',
                '26 - 35 años',
                '36 - 45 años',
                'Más de 45 años',
              ],
              (valor) => setState(() => edad = valor!),
            ),

            crearPregunta(
              '¿En qué clima utilizarás el perfume?',
              clima,
              ['Cálido', 'Frío', 'Templado', 'Variable'],
              (valor) => setState(() => clima = valor!),
            ),

            crearPregunta(
              '¿Para qué ocasión lo necesitas?',
              ocasion,
              [
                'Uso diario',
                'Trabajo o escuela',
                'Citas románticas',
                'Fiestas',
                'Eventos especiales',
              ],
              (valor) => setState(() => ocasion = valor!),
            ),

            crearPregunta(
              '¿Qué intensidad prefieres?',
              intensidad,
              ['Suave', 'Moderada', 'Intensa'],
              (valor) => setState(() => intensidad = valor!),
            ),

            crearPregunta(
              '¿Cuál es tu presupuesto?',
              presupuesto,
              [
                'Menos de \$500',
                '\$500 - \$1,000',
                '\$1,000 - \$2,000',
                '\$2,000 - \$3,500',
                'Más de \$3,500',
              ],
              (valor) => setState(() => presupuesto = valor!),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: buscarPerfume,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB28A45),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'BUSCAR MI PERFUME',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
