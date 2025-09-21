// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VideoImpl _$$VideoImplFromJson(Map<String, dynamic> json) => _$VideoImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  url: json['url'] as String,
  description: json['description'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
  durationSeconds: (json['durationSeconds'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$VideoImplToJson(_$VideoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'url': instance.url,
      'description': instance.description,
      'thumbnailUrl': instance.thumbnailUrl,
      'durationSeconds': instance.durationSeconds,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_$CreateVideoRequestImpl _$$CreateVideoRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CreateVideoRequestImpl(
  title: json['title'] as String,
  url: json['url'] as String,
  description: json['description'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
);

Map<String, dynamic> _$$CreateVideoRequestImplToJson(
  _$CreateVideoRequestImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'url': instance.url,
  'description': instance.description,
  'thumbnailUrl': instance.thumbnailUrl,
};
