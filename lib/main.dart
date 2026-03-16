import 'package:facebook/Homepage.dart';
import 'package:facebook/Login.dart';
import 'package:facebook/Profile.dart';
import 'package:facebook/Splashscreen.dart';
import 'package:flutter/material.dart';

void main ()
{
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}
