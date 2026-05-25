import 'package:flutter/material.dart';
import 'package:videos_app/video_details_screen.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String videoId;

  const VideoCard({super.key, required this.title, required this.videoId});

  @override
  Widget build(BuildContext context) {
    String thumbnail = "https://img.youtube.com/vi/$videoId/0.jpg";

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VideoDetailsScreen(title: title, videoId: videoId),
          ),
        );
      },

      child: Card(
        margin: const EdgeInsets.all(12),
        elevation: 4,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Image.network(
              thumbnail,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                title,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
