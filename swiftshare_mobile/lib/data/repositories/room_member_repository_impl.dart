import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../core/types/result.dart';
import '../../domain/entities/room_member.dart';
import '../../domain/repositories/room_member_repository.dart';

class RoomMemberRepositoryImpl implements RoomMemberRepository {
  final DioClient _dioClient;

  RoomMemberRepositoryImpl(this._dioClient);

  @override
  Future<Result<List<RoomMember>>> getRoomMembers(String roomId) async {
    return await _dioClient.request<List<RoomMember>>(
      '/api/room-members/$roomId',
      parser: (data) => (data as List)
          .map((json) => RoomMember.fromJson(json))
          .toList(),
    );
  }

  @override
  Future<Result<int>> getRoomMemberCount(String roomId) async {
    return await _dioClient.request<int>(
      '/api/room-members/$roomId/count',
      parser: (data) => data as int,
    );
  }

  @override
  Future<Result<RoomMember>> getRoomMember(String roomId, String userId) async {
    return await _dioClient.request<RoomMember>(
      '/api/room-members/$roomId/$userId',
      parser: (data) => RoomMember.fromJson(data),
    );
  }

  @override
  Future<Result<void>> removeMember(String roomId, String userId) async {
    return await _dioClient.request<void>(
      '/api/room-members/$roomId/$userId',
      method: 'DELETE',
    );
  }

  @override
  Future<Result<void>> updateMemberStatus(
    String roomId,
    String userId,
    UpdateMemberStatusRequest request,
  ) async {
    return await _dioClient.request<void>(
      '/api/room-members/$roomId/status',
      method: 'PUT',
      data: request.toJson(),
    );
  }
}

// Provider
final roomMemberRepositoryProvider = Provider<RoomMemberRepository>((ref) {
  return RoomMemberRepositoryImpl(DioClient());
});
