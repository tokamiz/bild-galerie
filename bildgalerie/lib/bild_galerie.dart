import 'package:bildgalerie/foto_card.dart';
import 'package:flutter/material.dart';

class BildGalerie extends StatelessWidget {
  BildGalerie({super.key});

  final List<String> images = [
    'assets/images/stpetersburg.jpg',
    'assets/images/nnovgorod.jpg',
    'assets/images/sonnenuntergang.jpg',
    'assets/images/elista.jpg',
    'assets/images/elista_mutter.jpg',
    'assets/images/elbrus.jpg',
    'assets/images/kuhe.jpg',
    'assets/images/kazbek.jpg',
    'assets/images/georgien.jpg',
    'assets/images/kalkberg.jpg',
    'assets/images/burg.jpg',
    'assets/images/vardzia.jpg',
    'assets/images/batumi.jpg',
    'assets/images/hagiasofia.jpg',
    'assets/images/mozaik.jpg',
    'assets/images/istambul.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bildgalerie')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: GridView.count(
          padding: EdgeInsets.all(24),
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 3 / 2,
          children: [
            for (final image in images)
              FotoCard(image: image),
          ],
        ),
      ),
    );
  }
}
