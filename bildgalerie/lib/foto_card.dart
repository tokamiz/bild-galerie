import 'package:bildgalerie/foto_card_view.dart';
import 'package:flutter/material.dart';

class FotoCard extends StatefulWidget {
  const new({super.key, required this.image});

  final Map<String, String> image;

  @override
  State<FotoCard> createState() => _FotoCardState();
}

class _FotoCardState extends State<FotoCard> {
  bool gross = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: widget.image['image']!,
            child: Image.asset(widget.image['image']!, fit: BoxFit.cover),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(8),
              child: Text(
                widget.image['title']!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Tangerine',
                  fontSize: 28,
                ),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: FotoCardView(widget: widget),
          ),
        ],
      ),
    );
  }
}
