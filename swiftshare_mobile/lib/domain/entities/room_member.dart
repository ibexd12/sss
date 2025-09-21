import 'package:freezed_annotation/freezed_annotation.dart';

part 'room_member.freezed.dart';
part 'room_member.g.dart';

@freezed
class RoomMember with _$RoomMember {
  const factory RoomMember({
    required String userId,
    required String roomId,
    required String status,
    required DateTime joinedAt,
  }) = _RoomMember;

  factory RoomMember.fromJson(Map<String, dynamic> json) => _$RoomMemberFromJson(json);
}

@freezed
class UpdateMemberStatusRequest with _$UpdateMemberStatusRequest {
  const factory UpdateMemberStatusRequest({
    required String status,
  }) = _UpdateMemberStatusRequest;

  factory UpdateMemberStatusRequest.fromJson(Map<String, dynamic> json) => 
      _$UpdateMemberStatusRequestFromJson(json);
}