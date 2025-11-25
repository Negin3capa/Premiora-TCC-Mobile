// widgets/ReelsWidget.dart
//
import 'package:flutter/material.dart';

class ReelsWidget extends StatelessWidget {
  final String videoUrl;
  final String description;

  const ReelsWidget({
    super.key,
    required this.videoUrl,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 450,
          color: Colors.black,
          alignment: Alignment.center,
          child: Icon(Icons.play_circle_fill, size: 100, color: Colors.white),
        ),
        Positioned(
          bottom: 20,
          left: 20,
          child: Text(
            description,
            style: TextStyle(color: Colors.white, fontSize: 14),
          ),
        )
      ],
    );
  }
}
