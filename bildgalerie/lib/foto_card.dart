import 'package:flutter/material.dart';

class FotoCard extends StatelessWidget {
  const new({
    super.key,
    required this.image,
  });

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber, width: 1.0, style: BorderStyle.solid, strokeAlign: BorderSide.strokeAlignInside),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.7),
            blurRadius: 8,
            offset: const Offset(0, 4)
          )
        ]
      ),
      child: Image.asset(image, width: 300)
    );
  }
}
