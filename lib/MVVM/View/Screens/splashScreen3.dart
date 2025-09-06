import 'package:flutter/material.dart';
import 'package:wholeflutter_course/MVVM/View/Services/SplashServices3.dart';

class SplashScreen3 extends StatefulWidget {
  const SplashScreen3({super.key});

  @override
  SplashScreen3State createState() => SplashScreen3State();
}

class SplashScreen3State extends State<SplashScreen3> {
  Splashservices3 splashservices3 = Splashservices3();

  @override
  void initState() {
    splashservices3.checkAuthentification(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Splash Screen",
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
    );
  }
}
