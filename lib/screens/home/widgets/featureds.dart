import 'dart:developer';

import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/main.dart';
import 'package:ecommerceapp/screens/home/widgets/hider_featuredd.dart';
import 'package:ecommerceapp/core/widgets/product.dart';
import 'package:flutter/material.dart';

class Popular extends StatefulWidget {
  const Popular({super.key});

  @override
  State<Popular> createState() => _PopularState();
}

class _PopularState extends State<Popular> {
  List<ProductModles> products = ProductsManager.productsIsPopular();
  @override
  Widget build(BuildContext context) {
    log(products.length.toString());
    return Column(
      children: [
        HiderFeaturedd(),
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
