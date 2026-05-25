import 'package:supabase_flutter/supabase_flutter.dart';
import 'video_model.dart';

class VideoService {
  final supabase = Supabase.instance.client;

  Future<List<VideoModel>> getVideos() async {
    final response = await supabase.from('videos').select();

    return response
        .map<VideoModel>((json) => VideoModel.fromJson(json))
        .toList();
  }
}
