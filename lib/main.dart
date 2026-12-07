// Keep using the Material widgets bundled with the Flutter SDK.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'controllers/product_controller.dart';
import 'services/product_service.dart';
import 'views/product_list.dart';
import 'views/product_scope.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ProductController controller;
  @override
  void initState() {
    super.initState();
    final service = ProductService();
    controller = ProductController(service);
  }

  @override
  Widget build(BuildContext context) => ProductScope(
    controller: controller,
    child: MaterialApp(
      title: 'Цахим дэлгүүр',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff245a48)),
        scaffoldBackgroundColor: const Color(0xfffaf8f2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff204b40),
          foregroundColor: Colors.white,
        ),
      ),
      home: const ProductList(),
    ),
  );
}
