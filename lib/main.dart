import 'dart:developer';

import 'package:flutter/material.dart';
import 'core/feature/services/serices.dart';
import 'core/feature/products/presentation/screens/products.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,


      home: ProductsScreen()
    );
  }
}

