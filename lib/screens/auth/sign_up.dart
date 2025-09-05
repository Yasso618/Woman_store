import 'package:ecommerceapp/core/firebase/firebase_auth.dart';
import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/main_index.dart';
import 'package:ecommerceapp/screens/auth/widgets/eye_bottom.dart';
import 'package:flutter/material.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'SignUp',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SignUpBody(),
    );
  }
}

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerPass = TextEditingController();
  final TextEditingController _controllerPhone = TextEditingController();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  final GlobalKey<FormState> _formKey = GlobalKey();
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: Column(
          children: [
            SizedBox(height: 100),
            TextFormField(
              autovalidateMode: _autovalidateMode,
              controller: _controllerName,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'enter name';
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(width: 2),
                ),
                label: Text('Full Name'),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              autovalidateMode: _autovalidateMode,
              controller: _controllerPhone,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'enter your phone';
                }
                return null;
              },
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(width: 2),
                ),
                label: Text('phone number'),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              autovalidateMode: _autovalidateMode,
              controller: _controllerEmail,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'enter email';
                }
                if (!value.contains('@')) {
                  return "enter '@'";
                }
                return null;
              },
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(width: 2),
                ),
                label: Text('Email'),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              autovalidateMode: _autovalidateMode,
              controller: _controllerPass,
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Enter Password';
                }
                if (value.length < 8) {
                  return 'The Password is less then 8 digits';
                }
                return null;
              },
              keyboardType: TextInputType.visiblePassword,
              obscureText: obscureText,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(width: 2),
                ),
                label: Text('Password'),
                suffixIcon: EyeBottom(
                  onPressed: (bool value) {
                    setState(() {
                      obscureText = value;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                // style: ElevatedButton.styleFrom(backgroundColor: ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final UserData user = UserData(
                      fullName: _controllerName.text,
                      email: _controllerEmail.text,
                      pass: _controllerPass.text,
                      phone: _controllerPhone.text,
                    );
                    final account = await FirebaseAuthApp.creatAccount(
                      user: user,
                    );
                    if (account is bool) {
                      if (account == true) {
                        Prefs.setBool('isLogin', true);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => MainIndex()),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(account.toString())),
                      );
                    }
                  } else {
                    setState(() {
                      _autovalidateMode = AutovalidateMode.always;
                    });
                  }
                },
                child: Text('Create an account'),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Login'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'By signing up, you agree to our Terms of Service and Privacy Policy.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xff9B9999),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserData {
  final String fullName;
  final String email;
  final String pass;
  final String phone;
  String? id;

  UserData({
    required this.fullName,
    required this.email,
    required this.pass,
    required this.phone,
    this.id,
  });
}
