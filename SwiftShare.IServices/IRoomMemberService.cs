using SwiftShare.Entities;

namespace SwiftShare.IServices;

public interface IRoomMemberService
{
    Task<IEnumerable<RoomMemberDto>> GetRoomMembersAsync(string roomId);
    Task<int> GetActiveRoomMemberCountAsync(string roomId);
    Task<RoomMemberDto?> GetRoomMemberAsync(string roomId, string userId);
    Task<bool> UpdateMemberStatusAsync(string roomId, string userId, bool isActive, string requesterId);
    Task<bool> RemoveRoomMemberAsync(string roomId, string userId, string requesterId);
}

public class RoomMemberDto
{
    public string Id { get; set; } = string.Empty;
    public string RoomId { get; set; } = string.Empty;
    public string UserId { get; set; } = string.Empty;
    public string UserName { get; set; } = string.Empty;
    public string ConnectionId { get; set; } = string.Empty;
    public DateTime JoinedAt { get; set; }
    public DateTime? LeftAt { get; set; }
    public bool IsActive { get; set; }
}