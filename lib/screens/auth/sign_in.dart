import 'package:ecommerceapp/core/firebase/firebase_auth.dart';
import 'package:ecommerceapp/core/services/prefs.dart';
import 'package:ecommerceapp/main_index.dart';
import 'package:ecommerceapp/screens/auth/sign_up.dart';
import 'package:ecommerceapp/screens/auth/widgets/eye_bottom.dart';
import 'package:flutter/material.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'SignIn',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SinInBody(),
    );
  }
}

class SinInBody extends StatefulWidget {
  const SinInBody({super.key});

  @override
  State<SinInBody> createState() => _SinInBodyState();
}

class _SinInBodyState extends State<SinInBody> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  bool _obsecure = true;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              obscureText: _obsecure,

              decoration: InputDecoration(
                suffixIcon: EyeBottom(
                  onPressed: (obscureText) {
                    setState(() {
                      _obsecure = obscureText;
                    });
                  },
                ),
                labelText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final result = await FirebaseAuthApp.login(
                      email: _emailController.text,
                      pass: _passwordController.text,
                    );
                    if (result == true) {
                      Prefs.setBool('isLogin', true);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => MainIndex()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(result.toString())),
                      );
                    }
                  }
                },
                child: Text('Sign In'),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don\'t have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUp()),
                    );
                  },
                  child: Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
