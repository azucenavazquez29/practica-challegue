import 'package:flutter/material.dart';
import 'package:flutter_application_practica/custom/custom_drawer.dart';
import 'package:flutter_application_practica/theme/theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _username = "Ragnar Vikingo";

  void _editUsername() {
    final controller = TextEditingController(text: _username);

    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF2B2B2B) : Colors.white,
          title: Text(
            "Editar nombre",
            style: TextStyle(color: isDark ? Colors.amber : Colors.brown),
          ),
          content: TextField(
            controller: controller,
            style: TextStyle(color: isDark ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: "Nuevo nombre",
              hintStyle: TextStyle(color: isDark ? Colors.white70 : Colors.black45),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Cancelar",
                style: TextStyle(color: isDark ? Colors.white70 : Colors.black54),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.amber : Colors.brown,
              ),
              onPressed: () {
                setState(() {
                  _username = controller.text.trim().isNotEmpty
                      ? controller.text.trim()
                      : _username;
                });
                Navigator.pop(context);
              },
              child: Text(
                "Guardar",
                style: TextStyle(color: isDark ? Colors.black : Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _logout() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final nameColor = isDark ? Colors.amber : Colors.brown;
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: RainbowAppBar(title: "Perfil"),
      ),
      drawer: const CustomDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/user.jpg'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _username,
                  style: TextStyle(fontSize: 24, color: nameColor),
                ),
                IconButton(
                  icon: Icon(Icons.edit, color: textColor),
                  onPressed: _editUsername,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'vikingo@vikings.com',
              style: TextStyle(fontSize: 18, color: textColor),
            ),
            const SizedBox(height: 30),
            Text(
              "“La victoria pertenece a los persistentes.”",
              style: TextStyle(
                fontSize: 16,
                color: textColor,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _logout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              icon: const Icon(Icons.exit_to_app, color: Colors.white),
              label: const Text(
                "Cerrar sesión",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}