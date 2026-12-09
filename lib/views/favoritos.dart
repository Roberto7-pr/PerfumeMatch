
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/favoritos_controller.dart';

class Favoritos extends StatelessWidget {
  const Favoritos({super.key});

  @override
  Widget build(BuildContext context) {
    final usuario = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F0E8),
        elevation: 0,
        title: const Text(
          'Mis favoritos',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF29231C),
          ),
        ),
      ),
      body: StreamBuilder(
        stream: FavoritosController.obtenerFavoritos(usuario.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFB28A45),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('No se pudieron cargar los favoritos.'),
            );
          }

          final favoritos = snapshot.data?.docs ?? [];

          if (favoritos.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: Color(0xFFB28A45),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Aún no tienes favoritos',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF29231C),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Guarda los perfumes que más te gusten.',
                    style: TextStyle(
                      color: Color(0xFF665D52),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favoritos.length,
            itemBuilder: (context, index) {
              final documento = favoritos[index];
              final perfume = documento.data();

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F0E8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.spa,
                          size: 32,
                          color: Color(0xFFB28A45),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              perfume['nombre'] ?? 'Sin nombre',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF29231C),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              perfume['marca'] ?? '',
                              style: const TextStyle(
                                color: Color(0xFF665D52),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '\$${(perfume['precio'] as num?)?.toStringAsFixed(0) ?? '0'} MXN',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB28A45),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.redAccent,
                        ),
                        onPressed: () async {
                          try {
                            await FavoritosController.eliminarFavorito(
                              usuario.uid,
                              documento.id,
                            );

                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Perfume eliminado'),
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('No se pudo eliminar'),
                                ),
                              );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
