import 'package:firebase_auth/firebase_auth.dart';
import 'package:firecourse/constants/app_color.dart';
import 'package:firecourse/view/widgets/textfieldapp.dart';
import 'package:flutter/material.dart';

import 'log_in.dart';

class SignUpPage extends StatelessWidget {
 SignUpPage({super.key});

  TextEditingController _emailcontroller = TextEditingController();

  TextEditingController _passwordcontroller = TextEditingController();

  Future<void> createUserWithEmailandPassword() async {
    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: _emailcontroller.text.trim(),
        password: _passwordcontroller.text.trim(),
      );
      print(userCredential);
    } on FirebaseAuthException catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[100],
        body: Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/images/img.png',),fit: BoxFit.cover,colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken))
          ),
          child: Center(
          child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [

    const SizedBox(height: 20),
      Text(
        "Welcome ",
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

    const SizedBox(height: 15),
    AppTextField(controller: _emailcontroller, hinttext:'Email'),
     SizedBox(height: 15),
   AppTextField(controller: _passwordcontroller, hinttext: 'Password'),



    const SizedBox(height: 25),
    ElevatedButton(
    onPressed: () async {
    await createUserWithEmailandPassword();
    },
    style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.symmetric(vertical: 14),
    backgroundColor: AppColor.walnut,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12)),

    ),child: const Text("Create Account",
        style: TextStyle(
            fontSize: 18, fontFamily: 'PlayfairDisplay')),
    ),
      const SizedBox(height: 15),
      TextButton(
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>  LoginPage()));
          },
          child: Text(
        "Already have an account? Log In",
        style: TextStyle(
          color: AppColor.dun,
          fontFamily: 'DancingScript',
          fontWeight: FontWeight.w800,
        ),
      ),
      )
    ],
    ),
          ),
          ),
        ),
    );
  }
}