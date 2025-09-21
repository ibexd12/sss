// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomImpl _$$RoomImplFromJson(Map<String, dynamic> json) => _$RoomImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  code: json['code'] as String,
  videoId: json['videoId'] as String,
  hostId: json['hostId'] as String,
  maxMembers: (json['maxMembers'] as num).toInt(),
  currentMemberCount: (json['currentMemberCount'] as num).toInt(),
  currentPosition: json['currentPosition'] as String,
  isPlaying: json['isPlaying'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
  video: json['video'] == null
      ? null
      : Video.fromJson(json['video'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$RoomImplToJson(_$RoomImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'code': instance.code,
      'videoId': instance.videoId,
      'hostId': instance.hostId,
      'maxMembers': instance.maxMembers,
      'currentMemberCount': instance.currentMemberCount,
      'currentPosition': instance.currentPosition,
      'isPlaying': instance.isPlaying,
      'createdAt': instance.createdAt.toIso8601String(),
      'video': instance.video,
    };

_$CreateRoomRequestImpl _$$CreateRoomRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CreateRoomRequestImpl(
  title: json['title'] as String,
  videoId: json['videoId'] as String,
  maxMembers: (json['maxMembers'] as num).toInt(),
);

Map<String, dynamic> _$$CreateRoomRequestImplToJson(
  _$CreateRoomRequestImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'videoId': instance.videoId,
  'maxMembers': instance.maxMembers,
};

_$JoinRoomByCodeRequestImpl _$$JoinRoomByCodeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$JoinRoomByCodeRequestImpl(code: json['code'] as String);

Map<String, dynamic> _$$JoinRoomByCodeRequestImplToJson(
  _$JoinRoomByCodeRequestImpl instance,
) => <String, dynamic>{'code': instance.code};

_$UpdatePlaybackRequestImpl _$$UpdatePlaybackRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdatePlaybackRequestImpl(
  positionSeconds: (json['positionSeconds'] as num).toDouble(),
  isPlaying: json['isPlaying'] as bool,
);

Map<String, dynamic> _$$UpdatePlaybackRequestImplToJson(
  _$UpdatePlaybackRequestImpl instance,
) => <String, dynamic>{
  'positionSeconds': instance.positionSeconds,
  'isPlaying': instance.isPlaying,
};
