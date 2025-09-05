import 'dart:developer';

import 'package:ecommerceapp/core/firebase/firebase_cloud_firestore.dart';
import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/screens/auth/sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthApp {
  static final firebase = FirebaseAuth.instance;

  static Future<dynamic> creatAccount({required UserData user}) async {
    try {
      final credential = await firebase.createUserWithEmailAndPassword(
        email: user.email,
        password: user.pass,
      );
      Prefs.setString('uid', credential.user!.uid);
      Prefs.setString('email', credential.user!.email!);
      Prefs.setString('name', user.fullName);
      Prefs.setString('phone', user.phone);
      await FirebaseCloudFirestore.addUser(
        id: credential.user!.uid,
        name: user.fullName,
        email: user.email,
        phone: user.phone,
      );
      return credential.user != null ? true : false;
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
      return e.message;
    } catch (e) {
      log(e.toString());
      return e.toString();
    }
  }

  static Future<dynamic> login({
    required String email,
    required String pass,
  }) async {
    try {
      final credential = await firebase.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );
      await FirebaseCloudFirestore.getUser(id: credential.user!.uid);
      return credential.user != null ? true : false;
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
      return e.message;
    } catch (e) {
      log(e.toString());
      return e.toString();
    }
  }

  static Future<dynamic> logout() async {
    try {
      await firebase.signOut();
      Prefs.clear();
      return true;
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
      return e.message;
    } catch (e) {
      log(e.toString());
      return e.toString();
    }
  }
}
