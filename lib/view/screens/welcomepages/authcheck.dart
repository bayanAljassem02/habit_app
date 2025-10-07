import 'package:firebase_auth/firebase_auth.dart';
import 'package:firecourse/cubit/habit_cubit.dart';

import 'package:firecourse/main.dart';
import 'package:firecourse/view/screens/mainhome/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'log_in.dart';


class AuthCheck extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // إذا لسا عم يحمل
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // إذا المستخدم مسجل دخول
        if (snapshot.hasData) {
          return BlocProvider(
            create: (context) =>HabitsCubit(),
            child: MainScreen(),
          );
        }

        // إذا مو مسجل دخول
        return LoginPage();
      },
    );
  }
}