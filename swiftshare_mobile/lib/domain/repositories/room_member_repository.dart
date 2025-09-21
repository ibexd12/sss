import '../entities/room_member.dart';
import '../../core/types/result.dart';

abstract class RoomMemberRepository {
  Future<Result<List<RoomMember>>> getRoomMembers(String roomId);

  Future<Result<int>> getRoomMemberCount(String roomId);

  Future<Result<void>> updateMemberStatus(
    String roomId,
    String userId,
    UpdateMemberStatusRequest request,
  );

  Future<Result<RoomMember>> getRoomMember(String roomId, String userId);

  Future<Result<void>> removeMember(String roomId, String userId);
}