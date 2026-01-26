import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wosha/features/main/presentation/screen/home_screen.dart';
import 'package:wosha/features/main/presentation/screen/profile_screen.dart';
import 'package:wosha/features/social/presentation/screen/chat_screen.dart';

class Routes{
  static const home = "/";
  static const settings = "/settings";
  static const profile = "/profile";
  static const login = "/login";
  static const register = "/register";
  static const social = "/social";
  static const chat = "/chat";
}

class AppRouter{
  static final GoRouter router = GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.chat,
        builder: (context, state) => const ChatScreen(),
      )
    ]
  );
}