
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../domain/repositories/video_repository_impl.dart';
import '../../domain/entities/update_video_request.dart';
import '../../core/types/result.dart';
import '../../domain/entities/video.dart';
import '../../domain/repositories/video_repository.dart';

// Repository provider
final videoRepositoryProvider = Provider<VideoRepository>((ref) {
  return VideoRepositoryImpl(DioClient());
});

// Videos controller
final videosControllerProvider = StateNotifierProvider<VideosController, AsyncValue<List<Video>>>((ref) {
  return VideosController(ref.read(videoRepositoryProvider));
});

// Individual video provider
final videoProvider = FutureProvider.family<Video, String>((ref, id) async {
  final repository = ref.read(videoRepositoryProvider);
  final result = await repository.getVideoById(id);
  
  return result.fold(
    (video) => video,
    (failure) => throw Exception(failure.message),
  );
});

class VideosController extends StateNotifier<AsyncValue<List<Video>>> {
  final VideoRepository _repository;
  
  List<Video> _videos = [];
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  String? _currentQuery;
  String? _currentTag;

  VideosController(this._repository) : super(const AsyncValue.loading());

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> loadVideos({String? query, String? tag}) async {
    if (_isLoadingMore) return;

    _currentQuery = query;
    _currentTag = tag;
    _currentPage = 1;
    _hasMore = true;

    state = const AsyncValue.loading();

    final result = await _repository.getVideos(
      query: query,
      tag: tag,
      page: _currentPage,
      pageSize: 20,
    );

    result.fold(
      (videos) {
        _videos = videos;
        _hasMore = videos.length >= 20;
        state = AsyncValue.data(_videos);
      },
      (failure) {
        state = AsyncValue.error(failure, StackTrace.current);
      },
    );
  }

  Future<void> loadMoreVideos() async {
    if (!_hasMore || _isLoadingMore) return;

    _isLoadingMore = true;
    _currentPage++;

    final result = await _repository.getVideos(
      query: _currentQuery,
      tag: _currentTag,
      page: _currentPage,
      pageSize: 20,
    );

    result.fold(
      (videos) {
        _videos.addAll(videos);
        _hasMore = videos.length >= 20;
        state = AsyncValue.data(_videos);
      },
      (failure) {
        // Don't update state on load more failure, just stop loading
        _currentPage--; // Revert page increment
      },
    );

    _isLoadingMore = false;
  }

  Future<void> searchVideos({String? query, String? tag}) async {
    await loadVideos(query: query, tag: tag);
  }

  Future<void> refreshVideos() async {
    await loadVideos(query: _currentQuery, tag: _currentTag);
  }

  Future<void> createVideo(CreateVideoRequest request) async {
    final result = await _repository.createVideo(request);
    
    result.fold(
      (video) {
        _videos.insert(0, video);
        state = AsyncValue.data(_videos);
      },
      (failure) {
        throw Exception(failure.message);
      },
    );
  }

  Future<Result<Video>> updateVideo(String id, Map<String, dynamic> updates) async {
    // Create update request from map
    final request = UpdateVideoRequest(
      title: updates['title'],
      url: updates['url'],
      description: updates['description'],
      thumbnailUrl: updates['thumbnailUrl'],
    );
    
    final result = await _repository.updateVideo(id, request);
    return result.fold(
      (video) {
        // Update the video in the list if it exists
        final currentVideos = state.value ?? [];
        final updatedVideos = currentVideos.map((v) => v.id == id ? video : v).toList();
        state = AsyncValue.data(updatedVideos);
        return Result.success(video);
      },
      (failure) => Result.failure(failure),
    );
  }

  Future<void> deleteVideo(String id) async {
    final result = await _repository.deleteVideo(id);
    
    result.fold(
      (_) {
        _videos.removeWhere((v) => v.id == id);
        state = AsyncValue.data(_videos);
      },
      (failure) {
        throw Exception(failure.message);
      },
    );
  }
}