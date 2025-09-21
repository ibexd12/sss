using SwiftShare.DAL.Repositories;
using SwiftShare.Entities;
using SwiftShare.IServices;

namespace SwiftShare.Services;

public class RoomMemberService : IRoomMemberService
{
    private readonly IMongoRepository<RoomMember> _roomMemberRepository;
    private readonly IRoomRepository _roomRepository;
    private readonly IMongoRepository<User> _userRepository;

    public RoomMemberService(
        IMongoRepository<RoomMember> roomMemberRepository,
        IRoomRepository roomRepository,
        IMongoRepository<User> userRepository)
    {
        _roomMemberRepository = roomMemberRepository;
        _roomRepository = roomRepository;
        _userRepository = userRepository;
    }

    public async Task<IEnumerable<RoomMemberDto>> GetRoomMembersAsync(string roomId)
    {
        if (string.IsNullOrEmpty(roomId)) return Enumerable.Empty<RoomMemberDto>();

        var members = await _roomMemberRepository.FindAsync(m => m.RoomId == roomId && m.IsActive);
        var memberDtos = new List<RoomMemberDto>();

        foreach (var member in members)
        {
            var user = await _userRepository.GetByIdAsync(member.UserId);
            memberDtos.Add(new RoomMemberDto
            {
                Id = member.Id,
                RoomId = member.RoomId,
                UserId = member.UserId,
                UserName = user?.DisplayName ?? "Unknown User",
                ConnectionId = member.ConnectionId,
                JoinedAt = member.JoinedAt,
                LeftAt = member.LeftAt,
                IsActive = member.IsActive
            });
        }

        return memberDtos.OrderBy(m => m.JoinedAt);
    }

    public async Task<int> GetActiveRoomMemberCountAsync(string roomId)
    {
        if (string.IsNullOrEmpty(roomId)) return 0;

        var count = await _roomMemberRepository.CountAsync(m => m.RoomId == roomId && m.IsActive);
        return (int)count;
    }

    public async Task<RoomMemberDto?> GetRoomMemberAsync(string roomId, string userId)
    {
        if (string.IsNullOrEmpty(roomId) || string.IsNullOrEmpty(userId)) return null;

        var member = await _roomMemberRepository.FindOneAsync(m => m.RoomId == roomId && m.UserId == userId);
        if (member == null) return null;

        var user = await _userRepository.GetByIdAsync(member.UserId);

        return new RoomMemberDto
        {
            Id = member.Id,
            RoomId = member.RoomId,
            UserId = member.UserId,
            UserName = user?.DisplayName ?? "Unknown User",
            ConnectionId = member.ConnectionId,
            JoinedAt = member.JoinedAt,
            LeftAt = member.LeftAt,
            IsActive = member.IsActive
        };
    }

    public async Task<bool> UpdateMemberStatusAsync(string roomId, string userId, bool isActive, string requesterId)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null) return false;

        // Only host can update member status (except for leaving)
        if (room.HostId != requesterId && isActive)
            throw new UnauthorizedAccessException("Only the room host can activate members");

        // Users can deactivate themselves
        if (room.HostId != requesterId && userId != requesterId)
            throw new UnauthorizedAccessException("You can only update your own status or must be the host");

        var member = await _roomMemberRepository.FindOneAsync(m => m.RoomId == roomId && m.UserId == userId);
        if (member == null) return false;

        member.IsActive = isActive;
        if (!isActive && member.LeftAt == null)
            member.LeftAt = DateTime.UtcNow;

        return await _roomMemberRepository.UpdateAsync(member.Id, member);
    }

    public async Task<bool> RemoveRoomMemberAsync(string roomId, string userId, string requesterId)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null) return false;

        // Only host can remove members (users can remove themselves via leave)
        if (room.HostId != requesterId && userId != requesterId)
            throw new UnauthorizedAccessException("Only the room host can remove members");

        var member = await _roomMemberRepository.FindOneAsync(m => m.RoomId == roomId && m.UserId == userId);
        if (member == null) return false;

        member.IsActive = false;
        member.LeftAt = DateTime.UtcNow;

        return await _roomMemberRepository.UpdateAsync(member.Id, member);
    }
}