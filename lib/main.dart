import 'package:chat_app/home_screen.dart';
import 'package:chat_app/login_screen/login_screen.dart';
import 'package:chat_app/register_screen/register_screen.dart';
import 'package:chat_app/themes/them_app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Apptheme.Lightmode,
      initialRoute: LoginScreen.routeName,
      routes: {HomeScreen.routeName: (context) => HomeScreen()
      ,RegisterScreen.routeName:(context)=>RegisterScreen()
        ,LoginScreen.routeName:(context)=>LoginScreen()

  },
    );
  }
}
