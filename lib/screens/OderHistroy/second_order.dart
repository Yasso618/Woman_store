import 'package:ecommerceapp/screens/searchs/search.dart';
import 'package:flutter/material.dart';

class SecondOrder extends StatelessWidget {
  const SecondOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffF8F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      height: 110,
      width: 500,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://chance-bag.com/cdn/shop/files/IMG-20230708-WA2324.jpg?v=1689589490&width=600',
            ),
          ),
          SizedBox(width: 12),
          Column(
            children: [
              Text(
                'Bag',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              SizedBox(height: 4),
              Text(
                'Dior',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: Color(0xff9B9999),
                ),
              ),
              SizedBox(height: 4),
              Text(
                r'150$',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: Color(0xff6055D8),
                ),
              ),
            ],
          ),

          Spacer(),
          SizedBox(
            height: 36,
            width: 93,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(Color(0xff6055D8)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Searched()),
                );
              },
              child: Text(
                'Track Order',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
