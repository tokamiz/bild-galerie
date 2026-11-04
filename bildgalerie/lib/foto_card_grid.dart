import 'package:flutter/material.dart';

class FotoCardGrid extends StatefulWidget {
  const FotoCardGrid({super.key, required this.image});

  final Map<String, String> image;

  @override
  State<FotoCardGrid> createState() => _FotoCardGridState();
}

class _FotoCardGridState extends State<FotoCardGrid> {
  bool zeigeTitel = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() {
        zeigeTitel = !zeigeTitel;
      }),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Colors.amber,
                width: 1.0,
                style: BorderStyle.solid,
                strokeAlign: BorderSide.strokeAlignInside,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.7),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Image.asset(widget.image['image']!, width: 300),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 30,
            child: AnimatedOpacity(
              opacity: zeigeTitel ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              child: Text(
                widget.image['title']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Tangerine',
                  color: Colors.white,
                  fontSize: 38,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
