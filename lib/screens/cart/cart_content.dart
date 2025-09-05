import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerceapp/screens/cart/cart_logic.dart';
import 'package:flutter/material.dart';

class ContinarOfProduct extends StatefulWidget {
  const ContinarOfProduct({
    super.key,
    required this.cartItem,
    required this.refresh,
  });
  final CartItem cartItem;
  final VoidCallback refresh;
  @override
  State<ContinarOfProduct> createState() => _ContinarOfProductState();
}

class _ContinarOfProductState extends State<ContinarOfProduct> {
  @override
  Widget build(BuildContext context) {
    log('refresh');
    return Column(
      children: [
        Container(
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
                child: Image.network(widget.cartItem.product.image!),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.cartItem.product.title!,
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  SizedBox(height: 4),
                  SizedBox(
                    width: 150,
                    child: Text(
                      widget.cartItem.product.description ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Color(0xff9B9999),
                      ),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${widget.cartItem.price} \$',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: Color(0xff6055D8),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      log('delete');
                      Cart.removeItem(widget.cartItem);
                      widget.refresh();
                      setState(() {});
                    },
                    icon: Icon(Icons.delete, color: Color(0xffF65A5A)),
                  ),
                  SizedBox(height: 34),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          log('remove');
                          Cart.remove(widget.cartItem);
                          widget.refresh();
                          setState(() {});
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff6055D8),
                          ),
                          child: Center(
                            child: Icon(Icons.remove, color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(width: 9),
                      Text(
                        widget.cartItem.quantity.toString(),
                        style: TextStyle(fontSize: 14),
                      ),
                      SizedBox(width: 9),
                      GestureDetector(
                        onTap: () {
                          Cart.add(widget.cartItem);
                          widget.refresh();
                          setState(() {});
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xff6055D8),
                          ),
                          child: Center(
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class Receipt extends StatelessWidget {
  const Receipt({super.key, required this.refresh});
  final VoidCallback refresh;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 800,
          height: 200,
          decoration: BoxDecoration(
            color: Color(0xffF8F7F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Order Summary',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Items',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff484848),
                      ),
                    ),
                    Spacer(),
                    Text('${Cart.items.length}'),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Subtotal',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff484848),
                      ),
                    ),
                    Spacer(),
                    Text('${Cart.total.toString()} \$'),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Discount',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff484848),
                      ),
                    ),
                    Spacer(),
                    Text(r'0%'),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      'Delivery Charges ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff484848),
                      ),
                    ),
                    Spacer(),
                    Text(r'0$'),
                  ],
                ),
                SizedBox(height: 10),
                Divider(),
                Row(
                  children: [
                    Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Text('${Cart.total.toString()} \$'),
                  ],
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: ElevatedButton(
            onPressed: () async {
              try {
                await FirebaseFirestore.instance
                    .collection('orders')
                    .add(Cart.toMap());
                Cart.clear();
                refresh();
              } on Exception catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('an error occured')));
              }
            },

            child: Text('Confirm Order'),
          ),
        ),
      ],
    );
  }
}
