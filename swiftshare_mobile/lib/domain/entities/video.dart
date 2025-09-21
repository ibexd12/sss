import 'package:freezed_annotation/freezed_annotation.dart';

part 'video.freezed.dart';
part 'video.g.dart';

@freezed
class Video with _$Video {
  const factory Video({
    required String id,
    required String title,
    required String url,
    String? description,
    String? thumbnailUrl,
    required int durationSeconds,
    required DateTime createdAt,
  }) = _Video;

  factory Video.fromJson(Map<String, dynamic> json) => _$VideoFromJson(json);
}

@freezed
class CreateVideoRequest with _$CreateVideoRequest {
  const factory CreateVideoRequest({
    required String title,
    required String url,
    String? description,
    String? thumbnailUrl,
  }) = _CreateVideoRequest;

  factory CreateVideoRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateVideoRequestFromJson(json);
}
