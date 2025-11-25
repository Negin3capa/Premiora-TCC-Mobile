// widgets/PostWidget.dart
//
import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  final String username;
  final String avatarUrl;
  final List<String> mediaUrls; // imgs / gifs / videos
  final String caption;

  const PostWidget({
    super.key,
    required this.username,
    required this.avatarUrl,
    required this.mediaUrls,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage(avatarUrl)),
          title: Text(username),
        ),
        SizedBox(
          height: 300,
          child: PageView.builder(
            itemCount: mediaUrls.length,
            itemBuilder: (context, index) {
              final url = mediaUrls[index];
              final isVideo = url.endsWith(".mp4") || url.endsWith(".mov");

              return isVideo
                  ? Center(child: Icon(Icons.videocam, size: 80))
                  : Image.network(url, fit: BoxFit.cover);
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.all(12),
          child: Text(caption),
        ),
      ],
    );
  }
}
