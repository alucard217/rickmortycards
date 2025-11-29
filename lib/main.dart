import 'package:flutter/material.dart';
import 'package:rick_morty_photocards/cardsPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CardsPage(),
    );
  }
}