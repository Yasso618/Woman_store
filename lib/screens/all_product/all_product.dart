import 'package:ecommerceapp/main.dart';
import 'package:ecommerceapp/screens/products/product_screen.dart';
import 'package:flutter/material.dart';

class AllProduct extends StatelessWidget {
  const AllProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductScreen(products: ProductsManager.products);
  }
}
