import 'package:bildgalerie/foto_card.dart';
import 'package:bildgalerie/foto_card_grid.dart';
import 'package:flutter/material.dart';

class BildGalerie extends StatelessWidget {
  BildGalerie({super.key});

  final List<Map<String, String>> fotos = [
    {
      'image': 'assets/images/stpetersburg.jpg',
      'title': 'St.Petersburg'
    },
    {
      'image': 'assets/images/nnovgorod.jpg',
      'title': 'Nizhnij Novgorod'
    },
    {
      'image': 'assets/images/sonnenuntergang.jpg',
      'title': 'Die Kalmykensteppe'
    },
    {
      'image': 'assets/images/elista.jpg',
      'title': 'Buddistische Tempel. Elista'
    },
    {
      'image': 'assets/images/elista_mutter.jpg',
      'title': 'Buddistische Tempel. Elista'
    },
    {
      'image': 'assets/images/elbrus.jpg',
      'title': 'Elbrus'
    },
    {
      'image': 'assets/images/kuhe.jpg',
      'title': 'Stapanzminda. Georgien'
    },
    {
      'image': 'assets/images/kazbek.jpg',
      'title': 'Kazbek. Georgien'
    },
    {
      'image': 'assets/images/georgien.jpg',
      'title': 'Georgien'
    },
    {
      'image': 'assets/images/kalkberg.jpg',
      'title': 'Kalkberg. Georgien'
    },
    {
      'image': 'assets/images/burg.jpg',
      'title': 'Burg. Georgien'
    },
    {
      'image': 'assets/images/vardzia.jpg',
      'title': 'Kloster Wardsia. Georgien'
    },
    {
      'image': 'assets/images/batumi.jpg',
      'title': 'Batumi. Georgien'
    },
    {
      'image': 'assets/images/hagiasofia.jpg',
      'title': 'Hagia Sophia. Istambul'
    },
    {
      'image': 'assets/images/mozaik.jpg',
      'title': 'Hagia Sophia. Mosaik. Istambul'
    },
    {
      'image': 'assets/images/istambul.jpg',
      'title': 'Istambul'
    },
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
            for (final foto in fotos) FotoCard(image: foto, ),
            for (final foto in fotos) FotoCardGrid(image: foto),
          ],
        ),
      ),
    );
  }
}
