import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_breaking/constants/colors.dart';
import 'package:flutter_breaking/presentation/screens/register_screan.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = "/splashscreen";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) => const RegisterScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.myblack,
      body: Center(
        child: Expanded(
          child: Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    // FadeInLeft(
    //   duration: const Duration(milliseconds: 900),
    //   child: Image.asset(
    //     "assets/images/rick.gif",
    //     width: 250,
    //     fit: BoxFit.contain,
    //   ),
    // ),
    const SizedBox(width: 8), 
    BounceInDown(
      from: 50,
      delay: const Duration(milliseconds: 900),
      duration: const Duration(milliseconds: 600),
      child: Image.asset(
        "assets/images/logo.png",
        width: 300, 
        fit: BoxFit.contain,
      ),
    ),
  ],
)

        ),
      ),
    );
  }
}
