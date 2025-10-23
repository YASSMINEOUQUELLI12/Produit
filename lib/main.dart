import 'package:flutter/material.dart';
import 'produits_list.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,   // thème bleu comme demandé
      ),
      home: const ProduitsList(),
    );
  }
}

