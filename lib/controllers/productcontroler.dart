
import 'package:avaliacao/models/product.dart';
import 'package:flutter/material.dart';

class ProductController {
 ProductController();
 final Product product = Product(name: 'Camisa', price: 129, icon: Icons.abc, availableSizes: ['P','M','G']);
 String selectedSize = 'M';
 int quantity = 1;
 bool isFavorite = false;
 double get subTotal => product.price * quantity;

 void toggleFavorite() => isFavorite = !isFavorite;

 
 
 void selectSize(String size) {
 
 
 }
 
 void increment() {
  quantity++; 
 // TODO
 }
 
 void decrement() {
 quantity--;
 }
}

String formatPrice(double value) {
  return 'R\$ ${value.toStringAsFixed(2).replaceAll('.', ',')}';
}