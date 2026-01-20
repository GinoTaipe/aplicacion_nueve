import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firestore_service.dart';
import '../pages/add_item_page.dart';

class ItemTile extends StatelessWidget {
  final QueryDocumentSnapshot item;
  final FirestoreService firestoreService;

  const ItemTile({super.key, required this.item, required this.firestoreService});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(item['nombre'] ?? 'Sin nombre'),
      subtitle: Text('Edad: ${item['edad'] ?? 'Desconocida'}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AddItemPage(
                    firestoreService: firestoreService,
                    item: item,
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              try {
                await firestoreService.deleteItem(item.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Usuario eliminado')),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error al eliminar usuario: $e')),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}