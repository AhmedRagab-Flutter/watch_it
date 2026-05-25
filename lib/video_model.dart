class VideoModel {
  final dynamic id;
  final String videoId;
  final String videoTitle;

  VideoModel({
    required this.id,
    required this.videoId,
    required this.videoTitle,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      videoId: json['video_id'],
      videoTitle: json['video_title'],
    );
  }
}
