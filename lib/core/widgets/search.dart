import 'package:ecommerceapp/main.dart';
import 'package:ecommerceapp/screens/searchs/search.dart';
import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            showSearch(
              context: context,
              delegate: ProductSearchDelegate(ProductsManager.products),
            );
          },
          icon: Icon(Icons.search, color: Colors.black),
        ),
        Spacer(),
        Icon(Icons.filter_list, color: Colors.black),
      ],
    );
  }
}
