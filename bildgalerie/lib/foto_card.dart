import 'package:flutter/material.dart';

class FotoCard extends StatelessWidget {
  const new({super.key, required this.image});

  final Map<String, String> image;
  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(image['image']!, fit: BoxFit.cover),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(8),
              child: Text(
                image['title']!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Tangerine',
                  fontSize: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
