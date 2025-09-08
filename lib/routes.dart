import 'package:flutter/material.dart';
import 'package:flutter_application_practica/screens/login_screen.dart';
import 'package:flutter_application_practica/screens/home_screen.dart';
import 'package:flutter_application_practica/screens/detail_screen.dart';
import 'package:flutter_application_practica/screens/profile_screen.dart';
import 'package:flutter_application_practica/screens/settings_screen.dart';

/// Definición de rutas de la app
final Map<String, WidgetBuilder> appRoutes = {
  '/login': (context) => const LoginScreen(),
  '/home': (context) => const HomeScreen(),
  '/detail': (context) => const DetailScreen(),
  '/profile': (context) => const ProfileScreen(),
  '/settings': (context) => const SettingsScreen(),
};