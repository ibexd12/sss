import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_client.dart';
import '../../core/types/result.dart';
import '../entities/video.dart';
import '../entities/update_video_request.dart';
import '../../data/mappers/video_mapper.dart';
import 'video_repository.dart';

class VideoRepositoryImpl implements VideoRepository {
  final DioClient _dioClient;

  VideoRepositoryImpl(this._dioClient);

  @override
  Future<Result<List<Video>>> getVideos({
    String? query,
    String? tag,
    int page = 1,
    int pageSize = 20,
  }) async {
    return await _dioClient.request<List<Video>>(
      '/api/videos',
      queryParameters: {
        if (query != null) 'query': query,
        if (tag != null) 'tag': tag,
        'page': page,
        'pageSize': pageSize,
      },
      parser: (data) => VideoMapper.fromJsonList(data),
    );
  }

  @override
  Future<Result<List<Video>>> searchVideos({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) async {
    return await _dioClient.request<List<Video>>(
      '/api/videos/search',
      queryParameters: {
        'query': query,
        'page': page,
        'pageSize': pageSize,
      },
      parser: (data) => VideoMapper.fromJsonList(data),
    );
  }

  @override
  Future<Result<Video>> getVideoById(String id) async {
    return await _dioClient.request<Video>(
      '/api/videos/$id',
      parser: (data) => VideoMapper.fromJson(data),
    );
  }

  @override
  Future<Result<Video>> createVideo(CreateVideoRequest request) async {
    return await _dioClient.request<Video>(
      '/api/videos',
      method: 'POST',
      data: request.toJson(),
      parser: (data) => VideoMapper.fromJson(data),
    );
  }

  @override
  Future<Result<Video>> updateVideo(String id, UpdateVideoRequest request) async {
    return await _dioClient.request<Video>(
      '/api/videos/$id',
      method: 'PUT',
      data: request.toJson(),
      parser: (data) => VideoMapper.fromJson(data),
    );
  }

  @override
  Future<Result<void>> deleteVideo(String id) async {
    return await _dioClient.request<void>('/api/videos/$id', method: 'DELETE');
  }
}

// Provider
final videoRepositoryProvider = Provider<VideoRepository>((ref) {
  return VideoRepositoryImpl(DioClient());
});