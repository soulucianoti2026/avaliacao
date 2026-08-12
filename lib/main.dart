import 'package:flutter/material.dart';
import 'package:avaliacao/pages/product_page.dart';
import 'package:avaliacao/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: AppRoutes.routes,
      title: 'Camiseta +DevsEcomm',
      initialRoute: ProductPage.route,
    );
  }
}

