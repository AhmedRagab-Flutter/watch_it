import 'package:flutter/material.dart';
import 'package:videos_app/video_item.dart';
import 'package:videos_app/video_model.dart';
import 'package:videos_app/video_service.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Videos"), centerTitle: true),

      body: FutureBuilder<List<VideoModel>>(
        future: VideoService().getVideos(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final videos = snapshot.data ?? [];

          return ListView.builder(
            itemCount: videos.length,

            itemBuilder: (context, index) {
              final video = videos[index];

              return VideoCard(title: video.videoTitle, videoId: video.videoId);
            },
          );
        },
      ),
    );
  }
}
