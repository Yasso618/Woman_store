import 'package:ecommerceapp/core/firebase/firebase_auth.dart';
import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/screens/auth/sign_in.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(height: 100, width: double.infinity),
          CircleAvatar(
            backgroundColor: Colors.blue,
            radius: 58,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 55,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/image/profile.png'),
              ),
            ),
          ),
          Text(
            Prefs.getString('name'),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'Poppins',
            ),
          ),
          Text(
            Prefs.getString('email'),
            style: TextStyle(fontSize: 16, fontFamily: 'Poppins'),
          ),
          Text(
            Prefs.getString('phone'),
            style: TextStyle(fontSize: 16, fontFamily: 'Poppins'),
          ),
          Spacer(),
          TextButton(
            onPressed: () async {
              final res = await FirebaseAuthApp.logout();
              if (res is String) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.green,
                    content: Text(res.toString()),
                  ),
                );
              } else if (res is bool) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignIn()),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.green,
                    content: Text('Successfully Logout'),
                  ),
                );
              }
            },
            child: Text(
              'Sign Out',
              style: TextStyle(
                fontSize: 16,
                color: Colors.red,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
