
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/perfume.dart';
import '../controllers/recomendacion_controller.dart';
import '../controllers/favoritos_controller.dart';

class Resultados extends StatelessWidget {
  final List<Perfume> perfumes;
  final String genero;
  final String aroma;
  final String ocasion;
  final String intensidad;
  final String clima;
  final String presupuesto;

  const Resultados({
    super.key,
    required this.perfumes,
    required this.genero,
    required this.aroma,
    required this.ocasion,
    required this.intensidad,
    required this.clima,
    required this.presupuesto,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F0E8),
        foregroundColor: const Color(0xFF29231C),
        elevation: 0,
        title: const Text(
          'Tus recomendaciones',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: perfumes.isEmpty
          ? const Center(
              child: Text('No encontramos recomendaciones.'),
            )
          : Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Estas fragancias fueron seleccionadas de acuerdo con tus preferencias.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF665D52),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 5,
                    ),
                    itemCount: perfumes.length,
                    itemBuilder: (context, index) {
                      final perfume = perfumes[index];

                      final porcentaje =
                          RecomendacionController.calcularPorcentaje(
                        perfume: perfume,
                        genero: genero,
                        aroma: aroma,
                        ocasion: ocasion,
                        intensidad: intensidad,
                        clima: clima,
                        presupuesto: presupuesto,
                      );

                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (index == 0)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFB28A45),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'MEJOR RECOMENDACIÓN',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              if (index == 0)
                                const SizedBox(height: 14),
                              Row(
                                children: [
                                  Container(
                                    width: 65,
                                    height: 65,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF5F0E8),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: const Icon(
                                      Icons.spa,
                                      size: 35,
                                      color: Color(0xFFB28A45),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          perfume.nombre,
                                          style: const TextStyle(
                                            fontSize: 19,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF29231C),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          perfume.marca,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF665D52),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  _botonFavorito(context, perfume),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Compatibilidad',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF29231C),
                                    ),
                                  ),
                                  Text(
                                    '$porcentaje%',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFB28A45),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: porcentaje / 100,
                                  minHeight: 10,
                                  backgroundColor:
                                      const Color(0xFFE9E1D5),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                    Color(0xFFB28A45),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                perfume.descripcion,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF665D52),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _etiqueta(perfume.genero),
                                  _etiqueta(perfume.aroma),
                                  _etiqueta(perfume.intensidad),
                                  _etiqueta(perfume.clima),
                                ],
                              ),
                              const SizedBox(height: 15),
                              const Divider(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Precio aproximado',
                                    style: TextStyle(
                                      color: Color(0xFF665D52),
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '\$${perfume.precio.toStringAsFixed(0)} MXN',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFB28A45),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB28A45),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'VOLVER AL CUESTIONARIO',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _botonFavorito(BuildContext context, Perfume perfume) {
    final usuario = FirebaseAuth.instance.currentUser;

    if (usuario == null) {
      return const Icon(
        Icons.favorite_border,
        color: Color(0xFF8C8378),
      );
    }

    final referencia =
        FavoritosController.referencia(usuario.uid, perfume);

    return StreamBuilder(
      stream: referencia.snapshots(),
      builder: (context, snapshot) {
        final esFavorito = snapshot.data?.exists ?? false;

        return IconButton(
          tooltip: esFavorito
              ? 'Quitar de favoritos'
              : 'Agregar a favoritos',
          onPressed: () async {
            try {
              await FavoritosController.alternarFavorito(
                usuario.uid,
                perfume,
              );

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      esFavorito
                          ? 'Se quitó de favoritos'
                          : 'Se agregó a favoritos',
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'No se pudo actualizar el favorito.',
                    ),
                  ),
                );
              }
            }
          },
          icon: Icon(
            esFavorito ? Icons.favorite : Icons.favorite_border,
            color: esFavorito
                ? Colors.red
                : const Color(0xFF8C8378),
            size: 28,
          ),
        );
      },
    );
  }

  Widget _etiqueta(String texto) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 12,
          color: Color(0xFF665D52),
        ),
      ),
    );
  }
}
