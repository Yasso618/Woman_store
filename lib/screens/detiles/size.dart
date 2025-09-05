import 'package:flutter/material.dart';

class Size extends StatelessWidget {
  const Size({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Size',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Stack(
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 252, 250, 250),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xffCFCDCD),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    '8',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 252, 250, 250),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xffCFCDCD),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    '10',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(width: 8),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 252, 250, 250),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xffCFCDCD),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    '38',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(width: 8),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 252, 250, 250),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xffCFCDCD),
                      width: 2,
                    ),
                  ),
                  child: Text('40', style: TextStyle(color: Color(0xff9E9E9E))),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
