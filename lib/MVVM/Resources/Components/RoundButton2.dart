import 'package:flutter/material.dart';
import 'package:wholeflutter_course/MVVM/Resources/Appcolors.dart';

class RoundButton2 extends StatelessWidget {
  final String tittle;
  final bool loading;
  final VoidCallback onPress;
  const RoundButton2(
      {super.key,
      required this.tittle,
      this.loading = false,
      required this.onPress});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        height: 40,
        width: 200,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColor.buttonColor),
        child: Center(
            child: loading
                ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                : Text(
                    tittle,
                    style: const TextStyle(color: AppColor.whiteColor),
                  )),
      ),
    );
  }
}
