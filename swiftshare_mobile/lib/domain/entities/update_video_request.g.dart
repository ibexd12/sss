// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_video_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateVideoRequestImpl _$$UpdateVideoRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateVideoRequestImpl(
  title: json['title'] as String?,
  url: json['url'] as String?,
  description: json['description'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
);

Map<String, dynamic> _$$UpdateVideoRequestImplToJson(
  _$UpdateVideoRequestImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'url': instance.url,
  'description': instance.description,
  'thumbnailUrl': instance.thumbnailUrl,
};
