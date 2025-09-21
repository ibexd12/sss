import '../entities/message.dart';
import '../../core/types/result.dart';

abstract class ChatRepository {
  Future<Result<Message>> sendMessage(SendMessageRequest request);

  Future<Result<List<Message>>> getLatestMessages(String roomId);

  Future<Result<List<Message>>> getMessages({
    required String roomId,
    int page = 1,
    int pageSize = 20,
  });
}