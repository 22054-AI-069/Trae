import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:student_essentials/features/home/presentation/screens/home_screen.dart';
import 'package:student_essentials/features/profile/presentation/screens/profile_screen.dart';
import 'package:student_essentials/features/tools/presentation/screens/tools_screen.dart';
import 'package:student_essentials/shared/presentation/screens/root_screen.dart';

/// The router configuration for the app
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => RootScreen(child: child),
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/tools',
          name: 'tools',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ToolsScreen(),
          ),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ProfileScreen(),
          ),
        ),
      ],
    ),
  ],
);