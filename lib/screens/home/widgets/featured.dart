import 'dart:developer';

import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/main.dart';
import 'package:ecommerceapp/screens/home/widgets/hider_featured.dart';
import 'package:ecommerceapp/core/widgets/product.dart';
import 'package:flutter/material.dart';

class Featured extends StatefulWidget {
  const Featured({super.key});

  @override
  State<Featured> createState() => _FeaturedState();
}

class _FeaturedState extends State<Featured> {
  List<ProductModles> products = ProductsManager.productsIsFeatured();

  @override
  Widget build(BuildContext context) {
    log(products.length.toString());
    return Column(
      children: [
        HiderFeatured(),
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              return Product(productModles: products[index]);
            },
          ),
        ),
      ],
    );
  }
}
