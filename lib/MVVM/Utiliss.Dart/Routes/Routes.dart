import 'package:flutter/material.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/View/Screens/HomeScreen.dart';
import 'package:wholeflutter_course/MVVM/View/Screens/LoginScreen2.dart';
import 'package:wholeflutter_course/MVVM/View/Screens/singnupscreen2.dart';
import 'package:wholeflutter_course/MVVM/View/Screens/splashScreen3.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
// static Route<dynamic> generateRoutes (RouteSettings  settings ) {
// generateRoutes  " S " a ezafa nai kra ha

    switch (settings.name) {
      case RoutesName.splashScreen:
        {
          return MaterialPageRoute(
              builder: (BuildContext context) => const SplashScreen3());
        }
      case RoutesName.login:
        {
          return MaterialPageRoute(
              builder: (BuildContext context) => const LoginScreen2());
        }
      case RoutesName.signup:
        {
          return MaterialPageRoute(
              builder: (BuildContext context) => const SignUpScreen2());
        }
      case RoutesName.home:
        {
          return MaterialPageRoute(
              builder: (BuildContext context) => const HomeScreen());
        }
      default:
        {
          return MaterialPageRoute(builder: (_) {
            return const Scaffold(
              body: Center(child: Text("No  route defined")),
            );
          });
        }
    }
  }
}
