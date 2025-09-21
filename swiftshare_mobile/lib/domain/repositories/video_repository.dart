import '../entities/video.dart';
import '../entities/update_video_request.dart';
import '../../core/types/result.dart';

abstract class VideoRepository {
  Future<Result<List<Video>>> getVideos({
    String? query,
    String? tag,
    int page = 1,
    int pageSize = 20,
  });

  Future<Result<List<Video>>> searchVideos({
    required String query,
    int page = 1,
    int pageSize = 20,
  });

  Future<Result<Video>> getVideoById(String id);

  Future<Result<Video>> createVideo(CreateVideoRequest request);

  Future<Result<Video>> updateVideo(String id, UpdateVideoRequest request);

  Future<Result<void>> deleteVideo(String id);
}