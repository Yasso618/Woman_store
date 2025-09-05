import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerceapp/core/models/product_modles.dart';
import 'package:ecommerceapp/core/services/prefs.dart';

class FirebaseCloudFirestore {
  static final FirebaseFirestore _instance = FirebaseFirestore.instance;
  static Future<dynamic> addUser({
    required String id,
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      await _instance.collection('users').doc(id).set({
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
      });
    } on FirebaseException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<dynamic> getUser({required String id}) async {
    try {
      var response = await _instance.collection('users').doc(id).get();
      var data = response.data();
      Prefs.setString('email', data!['email']);
      Prefs.setString('name', data['name']);
      Prefs.setString('phone', data['phone']);
      Prefs.setString('id', data['id']);
    } on FirebaseException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<List<ProductModles>> getAllProducts() async {
    var response = await _instance.collection('products').get();
    return response.docs.map((e) => ProductModles.fromMap(e.data())).toList();
  }

  static Future<void> getAllUsers() async {
    final users = await _instance.collection('users').get();
    for (var user in users.docs) {
      print(user.data());
    }
  }

  static Future<void> getSingleUser() async {
    final user = await _instance.collection('users').doc('user123').get();
    print(user.data());
  }

  static Future<void> getAllProduct() async {
    final products = await _instance.collection('products').get();
    for (var product in products.docs) {
      print(product.data());
    }
  }

  static Future<void> addOrdar() async {
    await _instance.collection('ordars').add({'name': 'John Doe', 'age': 30});
  }
}
