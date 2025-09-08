import 'package:flutter/material.dart';
import '../custom/custom_drawer.dart';
import '../main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = MyApp.of(context)?.isDarkMode ?? false;

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: Colors.amber),
              title: Text(isDark ? 'Tema Oscuro' : 'Tema Claro'),
              trailing: Switch(value: isDark, onChanged: (_) => MyApp.of(context)?.toggleTheme(), activeColor: Colors.amber),
              onTap: () => MyApp.of(context)?.toggleTheme(),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.amber),
              title: const Text('Acerca de'),
              onTap: () {
                showAboutDialog(context: context, applicationName: 'Vikingos UI Challenge', applicationVersion: '1.0.0', children: const [Text('Práctica UI Challenge con Flutter.')]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
