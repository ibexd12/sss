import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/dio_client.dart';
import '../../core/types/result.dart';
import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final DioClient _dioClient;

  ChatRepositoryImpl(this._dioClient);

  @override
  Future<Result<List<Message>>> getLatestMessages(String roomId) async {
    return await _dioClient.request<List<Message>>(
      '/api/chat/$roomId/messages/latest',
      parser: (data) => (data as List)
          .map((json) => Message.fromJson(json))
          .toList(),
    );
  }

  @override
  Future<Result<List<Message>>> getMessages({
    required String roomId,
    int page = 1,
    int pageSize = 50,
  }) async {
    return await _dioClient.request<List<Message>>(
      '/api/chat/$roomId/messages',
      queryParameters: {
        'page': page,
        'pageSize': pageSize,
      },
      parser: (data) => (data as List)
          .map((json) => Message.fromJson(json))
          .toList(),
    );
  }

  @override
  Future<Result<Message>> sendMessage(SendMessageRequest request) async {
    return await _dioClient.request<Message>(
      '/api/chat/messages',
      method: 'POST',
      data: request.toJson(),
      parser: (data) => Message.fromJson(data),
    );
  }
}

// Provider
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(DioClient());
});
