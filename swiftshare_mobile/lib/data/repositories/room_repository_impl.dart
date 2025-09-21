import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../core/types/result.dart';
import '../../domain/entities/room.dart';
import '../../domain/repositories/room_repository.dart';

class RoomRepositoryImpl implements RoomRepository {
  final DioClient _dioClient;

  RoomRepositoryImpl(this._dioClient);

  @override
  Future<Result<List<Room>>> getLiveRooms() async {
    return await _dioClient.request<List<Room>>(
      '/api/rooms/live',
      parser: (data) => (data as List)
          .map((json) => Room.fromJson(json))
          .toList(),
    );
  }

  Future<Result<List<Room>>> getRooms({
    int page = 1,
    int pageSize = 20,
  }) async {
    return await _dioClient.request<List<Room>>(
      '/api/rooms',
      queryParameters: {
        'page': page,
        'pageSize': pageSize,
      },
      parser: (data) => (data as List)
          .map((json) => Room.fromJson(json))
          .toList(),
    );
  }

  @override
  Future<Result<Room>> getRoomById(String id) async {
    return await _dioClient.request<Room>(
      '/api/rooms/$id',
      parser: (data) => Room.fromJson(data),
    );
  }

  @override
  Future<Result<Room>> createRoom(CreateRoomRequest request) async {
    return await _dioClient.request<Room>(
      '/api/rooms',
      method: 'POST',
      data: request.toJson(),
      parser: (data) => Room.fromJson(data),
    );
  }

  @override
  Future<Result<Room>> joinRoomByCode(JoinRoomByCodeRequest request) async {
    return await _dioClient.request<Room>(
      '/api/rooms/join',
      method: 'POST',
      data: request.toJson(),
      parser: (data) => Room.fromJson(data),
    );
  }

  @override
  Future<Result<void>> leaveRoom(String roomId) async {
    return await _dioClient.request<void>(
      '/api/rooms/$roomId/leave',
      method: 'POST',
    );
  }

  @override
  Future<Result<void>> deleteRoom(String roomId) async {
    return await _dioClient.request<void>(
      '/api/rooms/$roomId',
      method: 'DELETE',
    );
  }

  @override
  Future<Result<Room>> joinRoomById(String roomId) async {
    return await _dioClient.request<Room>(
      '/api/rooms/$roomId/join',
      method: 'POST',
      parser: (data) => Room.fromJson(data),
    );
  }

  @override
  Future<Result<void>> updatePlayback(
    String roomId,
    UpdatePlaybackRequest request,
  ) async {
    return await _dioClient.request<void>(
      '/api/rooms/$roomId/playback',
      method: 'PUT',
      data: request.toJson(),
    );
  }

  Future<Result<void>> updatePlaybackState(
    String roomId,
    UpdatePlaybackRequest request,
  ) async {
    return await _dioClient.request<void>(
      '/api/rooms/$roomId/playback',
      method: 'PUT',
      data: request.toJson(),
    );
  }
}

// Provider
final roomRepositoryProvider = Provider<RoomRepository>((ref) {
  return RoomRepositoryImpl(DioClient());
});
