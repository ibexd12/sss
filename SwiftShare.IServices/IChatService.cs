using SwiftShare.Entities;

namespace SwiftShare.IServices;

public interface IChatService
{
    Task<MessageDto> SendMessageAsync(string roomId, string senderId, string senderName, string content);
    Task<IEnumerable<MessageDto>> GetRoomMessagesAsync(string roomId, int limit = 50);

    // 🔥 Add pagination method
    Task<IEnumerable<MessageDto>> GetRoomMessagesWithPaginationAsync(string roomId, int skip, int take);
}

public class MessageDto
{
    public string Id { get; set; } = string.Empty;
    public string RoomId { get; set; } = string.Empty;
    public string SenderId { get; set; } = string.Empty;
    public string SenderName { get; set; } = string.Empty;
    public string Content { get; set; } = string.Empty;
    public DateTime Timestamp { get; set; }
    public MessageType MessageType { get; set; }
}
