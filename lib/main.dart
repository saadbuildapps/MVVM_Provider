// import 'package:flutter/material.dart';
// import 'package:wholeflutter_course/Covid_19_App/Screens/1covidsplashscreen.dart';
// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return 
       
//          MaterialApp(
//           title: 'Flutter Demo',
//           theme: ThemeData(
//             colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//             useMaterial3: true,
//           ),
//           // home: const LoginScreen(),
//           // home: const SignUpScreen(),
//           // home:   const SplashScreen(),
//           // home: const CalculatorScreen(),
//           // home: const GetApiscreen(),
//           // home: const ComplexgetApi2Screen(),
//           home: const   CovidSplashScreen(),
//         );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/Routes.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/View_Model/Autth_view_model.dart';
import 'package:wholeflutter_course/MVVM/View_Model/user_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
      return MultiProvider(
      providers: [
        // ChangeNotifierProvider(create: (_) => AutthViewModel()),
        ChangeNotifierProvider(create: (context) {
          return AutthViewModel();
        }),
        
        ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) {
          return UserViewModel();
        }),

        //  ChangeNotifierProvider(create: (context) {
        //   return AuthViewModel(context);
        // }),
        // ChangeNotifierProvider(create: (_) {
        //   return UserViewModel();
        // })

      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: RoutesName.splashScreen,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
