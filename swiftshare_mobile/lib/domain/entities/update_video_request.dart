import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_video_request.freezed.dart';
part 'update_video_request.g.dart';

@freezed
class UpdateVideoRequest with _$UpdateVideoRequest {
  const factory UpdateVideoRequest({
    String? title,
    String? url,
    String? description,
    String? thumbnailUrl,
  }) = _UpdateVideoRequest;

  factory UpdateVideoRequest.fromJson(Map<String, dynamic> json) => 
      _$UpdateVideoRequestFromJson(json);
}
