import '../../domain/entities/video.dart';

class VideoMapper {
  static Video fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'] as String,
      title: json['title'] as String,
      url: json['url'] as String,
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      durationSeconds: json['durationSeconds'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  static List<Video> fromJsonList(dynamic jsonList) {
    if (jsonList is! List) return [];
    return jsonList
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }

  static Map<String, dynamic> toJson(Video video) {
    return {
      'id': video.id,
      'title': video.title,
      'url': video.url,
      'description': video.description,
      'thumbnailUrl': video.thumbnailUrl,
      'durationSeconds': video.durationSeconds,
      'createdAt': video.createdAt.toIso8601String(),
    };
  }
}