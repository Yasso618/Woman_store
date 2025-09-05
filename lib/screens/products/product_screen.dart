import 'dart:developer';

import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/core/widgets/product.dart';
import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key, required this.products});
  final List<ProductModles> products;
  @override
  Widget build(BuildContext context) {
    log('product screen ${products.length.toString()}');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Products', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
      body: AllProductBody(products: products),
    );
  }
}

class AllProductBody extends StatelessWidget {
  const AllProductBody({super.key, required this.products});
  final List<ProductModles> products;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 155 / 180,
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 32,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return Product(productModles: products[index]);
      },
    );
  }
}
