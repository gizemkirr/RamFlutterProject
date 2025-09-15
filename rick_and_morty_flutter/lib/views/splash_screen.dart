import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rick_and_morty_flutter/views/ram_list_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      Duration(seconds: 3),
        () => Navigator.pushReplacement(context, (MaterialPageRoute(builder: (context) => ListScreen())))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: Text("Splash Screen"),
        backgroundColor: Colors.green.shade300,
      ),
      body: Center(
          child: Lottie.asset("assets/welcome_plants.json"),
        ),
    );
  }
}
