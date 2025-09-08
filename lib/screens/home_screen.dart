import 'package:flutter/material.dart';
import 'package:flutter_application_practica/custom/custom_card.dart';
import 'package:flutter_application_practica/custom/custom_drawer.dart';
import 'package:flutter_application_practica/theme/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        "title": "Vikingo",
        "description": "Explora los mares del norte",
        "image": "assets/animation1.jpg",
      },
      {
        "title": "Guerreros",
        "description": "Prepara tu clan para la batalla",
        "image": "assets/animation2.jpg",
      },
      {
        "title": "Toro",
        "description": "Equípate con el mejor arsenal toro vikingo",
        "image": "assets/toro.jpg",
      },
    ];

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: RainbowAppBar(title: "Vikingos"),
      ),
      drawer: const CustomDrawer(),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail',
                arguments: item,
              );
            },
            child: CustomCard(
              title: item["title"]!,
              description: item["description"]!,
              imagePath: item["image"]!,
            ),
          );
        },
      ),
    );
  }
}