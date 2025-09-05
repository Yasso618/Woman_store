import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/screens/detiles/elvated_button.dart';
import 'package:flutter/material.dart';
import 'package:ecommerceapp/screens/detiles/description.dart';
import 'package:ecommerceapp/screens/detiles/title_price.dart';

class ProductDetiles extends StatelessWidget {
  const ProductDetiles({super.key, required this.product});
  final ProductModles product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: DetilesBody(product: product));
  }
}

class DetilesBody extends StatelessWidget {
  const DetilesBody({super.key, required this.product});
  final ProductModles product;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  product.image!,
                  width: double.infinity,
                  height: 450,
                  fit: BoxFit.fill,
                ),
              ),
              Positioned(
                top: 40,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TitleAndPrice(product: product),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Description(product: product),
          ),
          SizedBox(height: 10),

          // Padding(padding: const EdgeInsets.all(16), child: Size()),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Elvatedbutton(productModles: product),
          ),
        ],
      ),
    );
  }
}
