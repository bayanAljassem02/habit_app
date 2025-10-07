import 'package:firebase_auth/firebase_auth.dart';
import 'package:firecourse/main.dart';

import 'package:firecourse/view/screens/mainhome/main_screen.dart';
import 'package:firecourse/view/screens/welcomepages/sign_in.dart';
import 'package:firecourse/view/widgets/textfieldapp.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_color.dart';



class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();

  bool _isLoading = false;

  Future<void> loginUserwithEmailAndPassword() async {
    setState(() {
      _isLoading = true;
    });

    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailcontroller.text.trim(),
        password: _passwordcontroller.text.trim(),
      );

      print('loginCorrect ::::${userCredential.user?.email}');

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    } on FirebaseAuthException catch (e) {
      print("Login Error: ${e.message}");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "there is something wrong in login")),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
                  'assets/images/img.png',
                ),
                fit: BoxFit.cover,
                colorFilter:
                    ColorFilter.mode(Colors.black54, BlendMode.darken))),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 20),
                Text(
                  "Welcome Back",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 28,
                      fontFamily: 'PlayfairDisplay',
                      color: AppColor.walnut),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "we will help you to Be the best of you ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 18,
                      fontFamily: 'DancingScript',
                      color: AppColor.walnut),
                ),
                const SizedBox(height: 30),
                AppTextField(
                  controller: _emailcontroller,
                  hinttext: 'Email',
                ),
                const SizedBox(height: 15),
                AppTextField(
                    controller: _passwordcontroller, hinttext: 'Password'),
                const SizedBox(height: 25),

                // زر تسجيل الدخول أو دائرة تحميل
                _isLoading
                    ? Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: () async {
                          await loginUserwithEmailAndPassword();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.walnut,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("Log In",
                            style: TextStyle(
                                fontSize: 18, fontFamily: 'PlayfairDisplay')),
                      ),

                const SizedBox(height: 15),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpPage()),
                    );
                  },
                  child: Text(
                    "Don't have an account? Sign Up",
                    style: TextStyle(
                      color: AppColor.dun,
                      fontFamily: 'DancingScript',
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
