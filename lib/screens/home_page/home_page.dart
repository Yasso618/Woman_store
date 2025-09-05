import 'dart:developer';

import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/screens/cart/cart_logic.dart';
import 'package:ecommerceapp/screens/cart/cart_screen.dart';
import 'package:ecommerceapp/screens/home/home.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomeBody(),

      appBar: AppBar(
        flexibleSpace: Container(decoration: BoxDecoration()),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                log('profile');
              },
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/image/profile.png'),
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello!',
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
                SizedBox(height: 5),
                Text(
                  Prefs.getString('name'), // UserData().userdata!.name,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Spacer(flex: 2),
            CartIconAndCount(),
          ],
        ),
      ),
    );
  }
}

class CartIconAndCount extends StatefulWidget {
  const CartIconAndCount({super.key});

  @override
  State<CartIconAndCount> createState() => _CartIconAndCountState();
}

class _CartIconAndCountState extends State<CartIconAndCount> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CartOrder(
                  refresh: () {
                    log('Icoon refresh');
                    setState(() {});
                  },
                ),
              ),
            );
          },
          icon: Icon(Icons.shopping_cart),
        ),
        Positioned(
          right: 3,
          top: 0,
          child: Text(
            Cart.items.length.toString(),
            style: TextStyle(
              color: Colors.red,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ],
    );
  }
}
