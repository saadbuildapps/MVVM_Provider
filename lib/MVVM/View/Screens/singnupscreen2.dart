import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:wholeflutter_course/MVVM/Resources/Components/RoundButton2.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/Routes/RoutesName.dart';
import 'package:wholeflutter_course/MVVM/Utiliss.Dart/utiles/utils.dart';
import 'package:wholeflutter_course/MVVM/View_Model/Autth_view_model.dart';

class SignUpScreen2 extends StatefulWidget {
  const SignUpScreen2({super.key});

  @override
  SignUpScreen2State createState() => SignUpScreen2State();
}

class SignUpScreen2State extends State<SignUpScreen2> {
  final ValueNotifier<bool> _obscurePassword = ValueNotifier<bool>(true);

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    _obscurePassword.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModelProvider = Provider.of<AutthViewModel>(context);
    final height = MediaQuery.of(context).size.height * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sign Up"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'email',
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
              ),
              onFieldSubmitted: (value) {
                Utils2.onChangeField(
                    context, emailFocusNode, passwordFocusNode);
              },
            ),
            ValueListenableBuilder(
              valueListenable: _obscurePassword,
              builder: (context, value, child) {
                return TextFormField(
                  obscureText: _obscurePassword.value,
                  controller: passwordController,
                  obscuringCharacter: '*',
                  focusNode: passwordFocusNode,
                  decoration: InputDecoration(
                    hintText: 'password',
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_open_rounded),
                    suffix: InkWell(
                      onTap: () {
                        _obscurePassword.value = !_obscurePassword.value;
                      },
                      child: Icon(
                        _obscurePassword.value
                            ? Icons.visibility_off_outlined
                            : Icons.visibility,
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: height * .05),
            RoundButton2(
              tittle: "Sign Up",
              loading: authViewModelProvider.SignUP_loading,
              onPress: () {
                if (emailController.text.isEmpty) {
                  Utils2.flushBarErrorMessage("email empty, fill it", context);
                } else if (passwordController.text.isEmpty) {
                  Utils2.flushBarErrorMessage(
                      "empty password, fill it", context);
                } else if (passwordController.text.length < 6) {
                  Utils2.flushBarErrorMessage(
                      "enter 6 digit password", context);
                } else {
                  Map<String, String> data = {
                    // 'email': emailController.text.toString(),
                    'email': "eve.holt@reqres.in",

                    'password': "cityslicka",
                  };
                  authViewModelProvider.signUpApi(data, context);

                  debugPrint("Api hit");
                }
              },
            ),
            SizedBox(
              height: height * .002,
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, RoutesName.login);
              },
              child: const Text("Alreaddy have an ccount? Login"),
            )
          ],
        ),
      ),
    );
  }
}
