
import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});
  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  // [nom, sélectionné]
  final List<List<dynamic>> liste = [
    ['1 Produit', false],
    ['2 Produit', true],
    ['3 Produit', false],
    ['4 Produit', false],
    ['5 Produit', false],
  ];

  final TextEditingController nomController = TextEditingController();

  void onChanged(bool? value, int index) {
    setState(() => liste[index][1] = value ?? false);
  }

  // === NOUVEAU: suppression multiple ===
  int get selectedCount => liste.where((e) => e[1] == true).length;
  bool get anySelected => selectedCount > 0;

  void deleteSelected() {
    final count = selectedCount;
    if (count == 0) return;

    setState(() {
      liste.removeWhere((e) => e[1] == true);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$count produit(s) supprimé(s)')),
    );
  }
  // =====================================

  void delProduit(int index) {
    setState(() => liste.removeAt(index));
  }

  void saveProduit() {
    final nom = nomController.text.trim();
    if (nom.isEmpty) return;
    setState(() => liste.add([nom, false]));
    nomController.clear();
    Navigator.of(context).pop();
  }

  void addProduit() {
    showDialog(
      context: context,
      builder: (_) => AddProduit(
        nomController: nomController,
        onAdd: saveProduit,
        onCancel: () => Navigator.pop(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produits'),
        actions: [
          IconButton(
            onPressed: anySelected ? deleteSelected : null, // désactivé si 0
            icon: const Icon(Icons.delete),
            tooltip: 'Supprimer la sélection',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index][0] as String,
            selProduit:  liste[index][1] as bool,
            onChanged: (v) => onChanged(v, index),
            delProduit: (ctx) => delProduit(index), // slide pour suppression unitaire
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addProduit,
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    super.dispose();
  }
}
