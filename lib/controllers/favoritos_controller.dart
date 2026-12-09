
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/perfume.dart';

class FavoritosController {
  static CollectionReference<Map<String, dynamic>> _coleccion(
    String uid,
  ) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('favoritos');
  }

  static String generarId(Perfume perfume) {
    return '${perfume.marca}_${perfume.nombre}'
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_');
  }

  static DocumentReference<Map<String, dynamic>> referencia(
    String uid,
    Perfume perfume,
  ) {
    return _coleccion(uid).doc(generarId(perfume));
  }

  static Future<void> alternarFavorito(
    String uid,
    Perfume perfume,
  ) async {
    final documento = referencia(uid, perfume);
    final existente = await documento.get();

    if (existente.exists) {
      await documento.delete();
    } else {
      await documento.set({
        'nombre': perfume.nombre,
        'marca': perfume.marca,
        'genero': perfume.genero,
        'aroma': perfume.aroma,
        'ocasion': perfume.ocasion,
        'intensidad': perfume.intensidad,
        'clima': perfume.clima,
        'precio': perfume.precio,
        'imagen': perfume.imagen,
        'descripcion': perfume.descripcion,
        'fechaAgregado': FieldValue.serverTimestamp(),
      });
    }
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>> obtenerFavoritos(
    String uid,
  ) {
    return _coleccion(uid).snapshots();
  }

  static Future<void> eliminarFavorito(
    String uid,
    String perfumeId,
  ) async {
    await _coleccion(uid).doc(perfumeId).delete();
  }
}
