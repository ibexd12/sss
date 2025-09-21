// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomMemberImpl _$$RoomMemberImplFromJson(Map<String, dynamic> json) =>
    _$RoomMemberImpl(
      userId: json['userId'] as String,
      roomId: json['roomId'] as String,
      status: json['status'] as String,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
    );

Map<String, dynamic> _$$RoomMemberImplToJson(_$RoomMemberImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'roomId': instance.roomId,
      'status': instance.status,
      'joinedAt': instance.joinedAt.toIso8601String(),
    };

_$UpdateMemberStatusRequestImpl _$$UpdateMemberStatusRequestImplFromJson(
  Map<String, dynamic> json,
) => _$UpdateMemberStatusRequestImpl(status: json['status'] as String);

Map<String, dynamic> _$$UpdateMemberStatusRequestImplToJson(
  _$UpdateMemberStatusRequestImpl instance,
) => <String, dynamic>{'status': instance.status};
