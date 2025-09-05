import 'package:ecommerceapp/screens/OderHistroy/first_order.dart';
import 'package:ecommerceapp/screens/OderHistroy/order_checked.dart';
import 'package:ecommerceapp/screens/OderHistroy/second_order.dart';
import 'package:ecommerceapp/screens/OderHistroy/third_order.dart';
import 'package:flutter/material.dart';

class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Orders', style: TextStyle(fontWeight: FontWeight.w600)),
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
      body: Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrdersChecked(),
          SizedBox(height: 24),
          FirstOrder(),
          SizedBox(height: 20),
          SecondOrder(),

          SizedBox(height: 20),
          ThirdOrder(),
        ],
      ),
    );
  }
}
