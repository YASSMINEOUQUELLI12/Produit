import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ProduitBox extends StatelessWidget {
  final String nomProduit;
  final bool selProduit;
  final ValueChanged<bool?>? onChanged;

  // 👉 fonction de suppression (reçoit le BuildContext, comme l’attend Slidable)
  final void Function(BuildContext context)? delProduit;

  const ProduitBox({
    super.key,
    required this.nomProduit,
    this.selProduit = false,
    this.onChanged,
    this.delProduit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),                 // (9) padding autour
      child: Slidable(
        // (8) actions à droite (glisser vers la gauche)
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: delProduit,                        // appelle le callback
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.circular(45),      // (9) radius sur l’action
            ),
          ],
        ),
        // contenu visuel de la ligne
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: Colors.yellow.shade100,                  // juste pour voir
            borderRadius: BorderRadius.circular(45),        // (9) radius sur la carte
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Checkbox(value: selProduit, onChanged: onChanged),
              Text(nomProduit),
            ],
          ),
        ),
      ),
    );
  }
}
