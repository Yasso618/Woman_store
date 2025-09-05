import 'dart:developer';

import 'package:ecommerceapp/screens/cart/cart_content.dart';
import 'package:ecommerceapp/screens/cart/cart_logic.dart';
import 'package:flutter/material.dart';

class CartOrder extends StatelessWidget {
  const CartOrder({super.key, this.isreturn = false, required this.refresh});
  final bool isreturn;
  final VoidCallback refresh;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Cart', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: isreturn
            ? IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              )
            : null,
      ),

      body: CartBody(refresh: refresh),
    );
  }
}

class CartBody extends StatefulWidget {
  const CartBody({super.key, required this.refresh});
  final VoidCallback refresh;
  @override
  State<CartBody> createState() => _CartBodyState();
}

class _CartBodyState extends State<CartBody> {
  List<CartItem> items = Cart.items;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ContinarOfProduct(
                  cartItem: items[index],
                  refresh: () {
                    log('refresh cart');
                    setState(() {});
                    items = Cart.items;
                    widget.refresh();
                  },
                );
              },
            ),
          ),
          Receipt(
            refresh: () {
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}
