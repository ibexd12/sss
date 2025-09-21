import '../entities/room.dart';
import '../../core/types/result.dart';

abstract class RoomRepository {
  Future<Result<Room>> createRoom(CreateRoomRequest request);

  Future<Result<Room>> getRoomById(String id);

  Future<Result<void>> deleteRoom(String id);

  Future<Result<Room>> joinRoomById(String roomId);

  Future<Result<Room>> joinRoomByCode(JoinRoomByCodeRequest request);

  Future<Result<void>> leaveRoom(String roomId);

  Future<Result<List<Room>>> getLiveRooms();

  Future<Result<void>> updatePlayback(String roomId, UpdatePlaybackRequest request);
}