import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wosha/features/main/presentation/screen/home_screen.dart';
import 'package:wosha/features/main/presentation/screen/profile_screen.dart';

class Routes{
  static const home = "/";
  static const settings = "/settings";
  static const profile = "/profile";
}

class AppRouter{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case Routes.profile:
        final userId = settings.arguments as String;
        return MaterialPageRoute(
            builder: (_) => ProfileScreen(id: userId)
        );

      default:
        return MaterialPageRoute(
            builder: (_) => HomeScreen()
        );
    }
  }
}