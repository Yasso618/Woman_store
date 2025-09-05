import 'package:ecommerceapp/core/firebase/firebase_cloud_firestore.dart';
import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/screens/splash_screen/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Prefs.inti();
  ProductsManager.getAllProducts();
  runApp(const Ecommerce());
}

class Ecommerce extends StatelessWidget {
  const Ecommerce({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll(Color(0xffFFFFFF)),
            textStyle: WidgetStateProperty.all<TextStyle>(
              TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: WidgetStateProperty.all(Color(0xff6055D8)),
          ),
        ),
      ),

      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class ProductsManager {
  static late List<ProductModles> _products;

  static Future<void> getAllProducts() async =>
      _products = await FirebaseCloudFirestore.getAllProducts();

  static List<ProductModles> get products => _products;

  static List<ProductModles> productsIsFeatured() {
    return _products.where((element) => element.isFeatured == true).toList();
  }

  static List<ProductModles> productsIsPopular() {
    return _products.where((element) => element.isPopular==true).toList();
  }
}
