import 'package:flutter/material.dart';
import 'package:wosha/core/constants/app_colors.dart';
import 'package:wosha/features/auth/presentation/widgets/social_button.dart';
import 'package:wosha/features/main/presentation/screen/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<StatefulWidget> createState()=> _LoginScreenState();

}

class _LoginScreenState extends State<LoginScreen>{


  @override
  Widget build(BuildContext context) {
    return(
      Scaffold(
        body: Text(
          "Login Screen"
        ),
      )
    );
  }
}