import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/screens/cart/cart_logic.dart';
import 'package:ecommerceapp/screens/cart/cart_screen.dart';
import 'package:flutter/material.dart';

class Elvatedbutton extends StatelessWidget {
  const Elvatedbutton({super.key, required this.productModles});
  final ProductModles productModles;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48,
              width: 245,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Color(0xff6055D8)),
                ),
                onPressed: () {
                  Cart.add(CartItem(product: productModles));
                },
                child: Text(
                  'Add to Cart',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              height: 48,
              width: 90,
              child: ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Color(0xffF8F7F7)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartOrder(refresh: () {}),
                    ),
                  );
                },
                child: Icon(Icons.shopping_cart, color: Colors.black),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
