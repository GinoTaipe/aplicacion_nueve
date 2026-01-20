import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get items as a stream for real-time updates
  Stream<QuerySnapshot> getItems() {
    return _db.collection('usuarios').snapshots();
  }

  // Add a new item
  Future<void> addItem(Map<String, dynamic> item) async {
    try {
      await _db.collection('usuarios').add(item);
    } catch (e) {
      throw Exception('Error al agregar usuario: $e');
    }
  }

  // Update an existing item
  Future<void> updateItem(String id, Map<String, dynamic> item) async {
    try {
      await _db.collection('usuarios').doc(id).update(item);
    } catch (e) {
      throw Exception('Error al actualizar usuario: $e');
    }
  }

  // Delete an item
  Future<void> deleteItem(String id) async {
    try {
      await _db.collection('usuarios').doc(id).delete();
    } catch (e) {
      throw Exception('Error al eliminar usuario: $e');
    }
  }
}