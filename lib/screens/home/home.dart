import 'package:ecommerceapp/core/widgets/search.dart';
import 'package:ecommerceapp/screens/home/widgets/banner_page_view.dart';
import 'package:ecommerceapp/screens/home/widgets/featured.dart';
import 'package:ecommerceapp/screens/home/widgets/featureds.dart';
import 'package:flutter/material.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Search(),
            SizedBox(height: 20),
            BannerPageView(),
            SizedBox(height: 20),
            Featured(),
            SizedBox(height: 20),
            Popular(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
