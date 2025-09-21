using SwiftShare.Entities;

namespace SwiftShare.IServices;

public interface IRoomService
{
    Task<RoomDto> CreateRoomAsync(CreateRoomRequest request, string userId);
    Task<IEnumerable<RoomDto>> GetActiveRoomsAsync();
    Task<RoomDto?> JoinRoomByCodeAsync(string code, string userId, string connectionId);
    Task<RoomDto?> JoinRoomAsync(string roomId, string userId, string connectionId); // ✅ Add this
    Task<bool> LeaveRoomAsync(string roomId, string userId);
    Task<bool> EndRoomAsync(string roomId, string userId);
    Task<RoomDto?> GetRoomByIdAsync(string roomId);
    Task<bool> UpdatePlaybackStateAsync(string roomId, TimeSpan position, bool isPlaying);
}
public class RoomDto
{
    public string Id { get; set; } = string.Empty;
    public string Title { get; set; } = string.Empty;
    public string Code { get; set; } = string.Empty;
    public string VideoId { get; set; } = string.Empty;
    public string HostId { get; set; } = string.Empty;
    public int MaxMembers { get; set; }
    public int CurrentMemberCount { get; set; }
    public TimeSpan CurrentPosition { get; set; }
    public bool IsPlaying { get; set; }
    public DateTime CreatedAt { get; set; }
    public VideoDto? Video { get; set; }
}

public class CreateRoomRequest
{
    public string Title { get; set; } = string.Empty;
    public string VideoId { get; set; } = string.Empty;
    public int MaxMembers { get; set; } = 10;
}