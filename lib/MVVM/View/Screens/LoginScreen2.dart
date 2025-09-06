import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wholeflutter_course/MVVM/Resources/Components/RoundButton2.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/utiles/utils.dart';
import 'package:wholeflutter_course/MVVM/View_Model/Autth_view_model.dart';

class LoginScreen2 extends StatefulWidget {
  const LoginScreen2({super.key});
  @override
  State<LoginScreen2> createState() => LoginScreen2State();
}

class LoginScreen2State extends State<LoginScreen2> {
  TextEditingController emialcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwrodFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    emialcontroller.dispose();
    passwordcontroller.dispose();
    emailFocusNode.dispose();
    passwrodFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AutthViewModel>(context);
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ValueListenableBuilder(valueListenable: valueListenable, builder: builder)
            TextFormField(
              controller: emialcontroller,
              focusNode: emailFocusNode,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'email',
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
              ),
              onFieldSubmitted: (value) {
                Utils2.onChangeField(
                    context, emailFocusNode, passwrodFocusNode);
              },
            ),

            TextFormField(
              controller: passwordcontroller,
              focusNode: passwrodFocusNode,
              obscuringCharacter: '*',
              decoration: const InputDecoration(
                hintText: 'password',
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_open_rounded),
                suffix: Icon(Icons.visibility_off_outlined),
              ),
            ),

            SizedBox(height: height * .05),
            RoundButton2(
              tittle: "Login",
              loading: AutthViewModel().loading,
              onPress: () {
                if (emialcontroller.text.isEmpty) {
                  Utils2.flushBarErrorMessage("email empty, fill it", context);
                } else if (passwordcontroller.text.isEmpty) {
                  Utils2.flushBarErrorMessage(
                      "empty password, fill it", context);
                } else if (passwordcontroller.text.length < 6) {
                  Utils2.flushBarErrorMessage(
                      "enter 6 digit password", context);
                } else {
                  Map<String, String> data = {
                    'email': emialcontroller.text.toString(),
                    'password': passwordcontroller.text.toString(),
                  };
                  provider.loginApi(data, context);

                  debugPrint("Api hit");
                }
              },
            ),
            SizedBox(
              height: height * .002,
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.signup);
              },
              child: const Text("Don,t have an ccount? Sign Up"),
            )
          ],
        ),
      ),
    );
  }
}
