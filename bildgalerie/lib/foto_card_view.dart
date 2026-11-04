import 'package:bildgalerie/foto_card.dart';
import 'package:flutter/material.dart';

class FotoCardView extends StatelessWidget {
  const new({
    super.key,
    required this.widget,
  });

  final FotoCard widget;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => Dialog(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(widget.image['image']!),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          widget.image['title']!,
                          style: const TextStyle(
                            fontFamily: 'Tangerine',
                            fontSize: 36,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    style: IconButton.styleFrom(backgroundColor: Colors.black54),
                    onPressed: () => Navigator.pop(context)), 
                  )
              ],
            ),
          ),
        );
      },
    );
  }
}
