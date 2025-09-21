import 'package:freezed_annotation/freezed_annotation.dart';
import 'video.dart';

part 'room.freezed.dart';
part 'room.g.dart';

@freezed
class Room with _$Room {
  const factory Room({
    required String id,
    required String title,
    required String code,
    required String videoId,
    required String hostId,
    required int maxMembers,
    required int currentMemberCount,
    required String currentPosition,
    required bool isPlaying,
    required DateTime createdAt,
    Video? video,
  }) = _Room;

  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);
}

@freezed
class CreateRoomRequest with _$CreateRoomRequest {
  const factory CreateRoomRequest({
    required String title,
    required String videoId,
    required int maxMembers,
  }) = _CreateRoomRequest;

  factory CreateRoomRequest.fromJson(Map<String, dynamic> json) => 
      _$CreateRoomRequestFromJson(json);
}

@freezed
class JoinRoomByCodeRequest with _$JoinRoomByCodeRequest {
  const factory JoinRoomByCodeRequest({
    required String code,
  }) = _JoinRoomByCodeRequest;

  factory JoinRoomByCodeRequest.fromJson(Map<String, dynamic> json) => 
      _$JoinRoomByCodeRequestFromJson(json);
}

@freezed
class UpdatePlaybackRequest with _$UpdatePlaybackRequest {
  const factory UpdatePlaybackRequest({
    required double positionSeconds,
    required bool isPlaying,
  }) = _UpdatePlaybackRequest;

  factory UpdatePlaybackRequest.fromJson(Map<String, dynamic> json) => 
      _$UpdatePlaybackRequestFromJson(json);
}