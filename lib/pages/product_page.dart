import 'package:avaliacao/controllers/productcontroler.dart';
import 'package:avaliacao/widgets/product_card.dart';
import 'package:avaliacao/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:avaliacao/widgets/app_text_field.dart';
import 'package:avaliacao/main.dart';



class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

static const String route = '/productpage';



  /*static const String _selectedSize = ProductController(product: _selectedSize);
  static const int _quantity = 0;
  static const bool _isFavorite = true;*/

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {

  ProductController productController = ProductController();

  @override
  Widget build(BuildContext context) {
    final double subtotal = productController.product.price * productController.quantity;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F1F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F1F6),
        title: Text(
          productController.product.name,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              ProductCard(
                onPressed: (){
                 setState(() {
                   productController.toggleFavorite();
                 });
                },
                product: productController.product,
                isFavorite: productController.isFavorite,

              ),
              const SizedBox(height: 24),
              SectionTitle(),
              const SizedBox(height: 12),
              Row(
                children: productController.product.availableSizes.map((size) {
                  final bool isSelected = size == productController.selectedSize;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Container(
                      width: 56,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFDCC9F2)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFB491E0)
                              : const Color(0xFFE0D6DD),
                        ),
                      ),
                      child: isSelected
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check,
                                  size: 14,
                                  color: Colors.black87,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  size,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            )
                          : Text(
                              size,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 28),
              const Text(
                'Quantidade',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              QuantitySelector(quantity: productController.quantity),
              const SizedBox(height: 28),
              Text(
                'Subtotal: ${formatPrice(subtotal)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.black,
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Adicionar à sacola',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ),
    );
  }
  }

class QuantitySelector extends StatelessWidget {
  const QuantitySelector({
    super.key, required this.quantity,


  });

final int quantity;


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black54),
          ),
          child: const Icon(
            Icons.remove,
            size: 18,
            color: Colors.black87,
          ),
        ),
        SizedBox(
          width: 48,
          child: Text(
            '${quantity}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black54),
          ),
          child: const Icon(
            Icons.add,
            size: 18,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
