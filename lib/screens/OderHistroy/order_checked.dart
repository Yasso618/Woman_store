import 'package:flutter/material.dart';

class OrdersChecked extends StatelessWidget {
  const OrdersChecked({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Active',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        Spacer(flex: 1),
        Text(
          'Completed',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        Spacer(flex: 1),
        Text(
          'Cancel',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
