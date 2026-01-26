import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wosha/features/main/presentation/screen/home_screen.dart';
import 'package:wosha/features/main/presentation/screen/profile_screen.dart';
import 'package:wosha/features/main/presentation/screen/settings_screen.dart';
import 'package:wosha/features/social/presentation/screen/chat_list_screen.dart';
import 'package:wosha/features/social/presentation/screen/chat_screen.dart';

class Routes {
  static const home = "/";
  static const settings = "/settings";
  static const profile = "/profile";
  static const login = "/login";
  static const register = "/register";
  static const social = "/social";
  static const chat = "/chat";
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '${Routes.profile}/:userId',
        builder: (context, state) {
          final String userId =
              state.pathParameters['userId'] ?? "user-id-not-found";
          return ProfileScreen(id: userId);
        },
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: Routes.chat,
        builder: (context, state) => const ChatListScreen(),
      ),
      GoRoute(
        path: '${Routes.chat}/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? "chat-id-not-found";
          return ChatScreen(id: id);
        },
      ),
    ],
  );
}
