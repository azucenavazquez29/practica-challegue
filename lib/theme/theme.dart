import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.grey[200],
    primaryColor: Colors.brown,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown, brightness: Brightness.light),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.brown,
      foregroundColor: Colors.white,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1C1C1C),
    primaryColor: Colors.brown,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown, brightness: Brightness.dark),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2B2B2B),
      foregroundColor: Colors.amber,
    ),
  );
}

class RainbowAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const RainbowAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [Colors.deepPurple, Colors.black87]
                : [
                    Colors.red,
                    Colors.orange,
                    Colors.yellow,
                    Colors.green,
                    Colors.blue,
                    Colors.indigo,
                    Colors.purple,
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}
