using SwiftShare.DAL.Repositories;
using SwiftShare.Entities;
using SwiftShare.IServices;

namespace SwiftShare.Services;

public class ChatService : IChatService
{
    private readonly IMessageRepository _messageRepository;

    public ChatService(IMessageRepository messageRepository)
    {
        _messageRepository = messageRepository;
    }

    public async Task<MessageDto> SendMessageAsync(string roomId, string senderId, string senderName, string content)
    {
        var message = new Message
        {
            RoomId = roomId,
            SenderId = senderId,
            SenderName = senderName,
            Content = content,
            Timestamp = DateTime.UtcNow,
            MessageType = MessageType.Text
        };

        await _messageRepository.CreateAsync(message);

        return new MessageDto
        {
            Id = message.Id,
            RoomId = message.RoomId,
            SenderId = message.SenderId,
            SenderName = message.SenderName,
            Content = message.Content,
            Timestamp = message.Timestamp,
            MessageType = message.MessageType
        };
    }

    public async Task<IEnumerable<MessageDto>> GetRoomMessagesAsync(string roomId, int limit = 50)
    {
        var messages = await _messageRepository.GetRoomMessagesAsync(roomId, limit);

        return messages.Select(m => new MessageDto
        {
            Id = m.Id,
            RoomId = m.RoomId,
            SenderId = m.SenderId,
            SenderName = m.SenderName,
            Content = m.Content,
            Timestamp = m.Timestamp,
            MessageType = m.MessageType
        });
    }

    // 🔥 New method with pagination
    public async Task<IEnumerable<MessageDto>> GetRoomMessagesWithPaginationAsync(string roomId, int skip, int take)
    {
        var allMessages = await _messageRepository.FindAsync(m => m.RoomId == roomId);

        var pagedMessages = allMessages
            .OrderByDescending(m => m.Timestamp)  // latest first
            .Skip(skip)
            .Take(take);

        return pagedMessages.Select(m => new MessageDto
        {
            Id = m.Id,
            RoomId = m.RoomId,
            SenderId = m.SenderId,
            SenderName = m.SenderName,
            Content = m.Content,
            Timestamp = m.Timestamp,
            MessageType = m.MessageType
        });
    }
}
