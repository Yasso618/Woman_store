import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:flutter/material.dart';

class TitleAndPrice extends StatelessWidget {
  const TitleAndPrice({super.key, required this.product});
  final ProductModles product;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.title!,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.star, color: Color(0xffFFC107)),
                SizedBox(width: 5),
                Text('4.5'),
                SizedBox(width: 4),
                Text(
                  '(20 Review)',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff7D7A7A),
                  ),
                ),
              ],
            ),
          ],
        ),
        Spacer(),
        Text(
          '${product.price} \$',
          style: TextStyle(
            color: Color(0xff6055D8),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
