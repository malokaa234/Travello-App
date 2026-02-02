import 'package:flutter/material.dart';
import 'package:travello2/auth/view/home/home_screen.dart';
import 'package:travello2/auth/view/login_screen.dart';
import 'package:travello2/auth/view/register_screen.dart';
import 'package:travello2/auth/view/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travelo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash_screen',
      routes: {
        '/splash_screen': (context) => const SplashScreen(),
        '/login_screen': (context) => const LoginScreen(),
        '/register_screen': (context) => const RegisterScreen(),
        '/home_screen': (context) => const HomeScreen(),
      },
    );
  }
}
