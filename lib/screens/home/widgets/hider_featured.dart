import 'package:ecommerceapp/main.dart';
import 'package:ecommerceapp/screens/products/product_screen.dart';
import 'package:flutter/material.dart';

class HiderFeatured extends StatelessWidget {
  const HiderFeatured({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Featured',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        Spacer(),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (BuildContext context) => ProductScreen(
                  products: ProductsManager.productsIsFeatured(),
                ),
              ),
            );
          },
          child: Text(
            'see all',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: Color(0xff6055D8),
            ),
          ),
        ),
      ],
    );
  }
}
