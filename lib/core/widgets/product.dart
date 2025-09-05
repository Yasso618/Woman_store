import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/screens/detiles/detiles.dart';
import 'package:flutter/material.dart';

class Product extends StatelessWidget {
  const Product({super.key, this.productModles});
  final ProductModles? productModles;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetiles(product: productModles!),
          ),
        );
      },
      child: SizedBox(
        width: 126,
        height: 143,
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: Image.network(
                        productModles?.image ??
                            'https://chance-bag.com/cdn/shop/files/IMG-20230708-WA2324.jpg?v=1689589490&width=600',

                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Positioned(right: 0, top: 0, child: FavoriteIcon()),
                  ],
                ),
              ),
              ProductInfo(productModles: productModles),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductInfo extends StatelessWidget {
  const ProductInfo({super.key, this.productModles});
  final ProductModles? productModles;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            productModles?.title ?? 'Bag',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '${productModles?.price} \$',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: Color(0xff6055D8),
            ),
          ),
        ],
      ),
    );
  }
}

class FavoriteIcon extends StatefulWidget {
  const FavoriteIcon({super.key});

  @override
  State<FavoriteIcon> createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  bool isActive = false;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        isActive = !isActive;
        setState(() {});
      },
      icon: isActive
          ? Icon(Icons.favorite, color: Colors.white)
          : Icon(Icons.favorite_outline, color: Colors.white),
    );
  }
}
