// widgets/PostListItem.dart
//
import 'package:flutter/material.dart';

class PostListItem extends StatelessWidget {
  final String thumbnail;
  final String title;
  final bool isVideo;

  const PostListItem({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.isVideo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            Container(
              width: 90,
              height: 90,
              margin: EdgeInsets.all(8),
              child: Image.network(thumbnail, fit: BoxFit.cover),
            ),
            if (isVideo)
              Positioned(
                right: 12,
                bottom: 12,
                child: Icon(Icons.play_circle_fill, color: Colors.white),
              ),
          ],
        ),
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }
}
