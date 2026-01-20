import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../widgets/item_list.dart';
import 'add_item_page.dart';

class HomePage extends StatelessWidget {
  final FirestoreService firestoreService = FirestoreService();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios de Firestore'),
      ),
      body: ItemList(firestoreService: firestoreService),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AddItemPage(firestoreService: firestoreService),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}