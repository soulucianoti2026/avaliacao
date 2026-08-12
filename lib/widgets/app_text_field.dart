import 'package:avaliacao/models/product.dart';
import 'package:flutter/material.dart';

class app_text_field extends StatelessWidget {
  const app_text_field({
    super.key,
    required this._product,
  });

  final Product _product;

  @override
  Widget build(BuildContext context) {
    return Text(
      _product.name,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
