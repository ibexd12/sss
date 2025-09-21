using SwiftShare.DAL.Repositories;
using SwiftShare.Entities;
using SwiftShare.IServices;

namespace SwiftShare.Services;

public class RoomService : IRoomService
{
    private readonly IRoomRepository _roomRepository;
    private readonly IVideoRepository _videoRepository;
    private readonly IMongoRepository<RoomMember> _roomMemberRepository;

    public RoomService(IRoomRepository roomRepository, IVideoRepository videoRepository, IMongoRepository<RoomMember> roomMemberRepository)
    {
        _roomRepository = roomRepository;
        _videoRepository = videoRepository;
        _roomMemberRepository = roomMemberRepository;
    }

    public async Task<RoomDto> CreateRoomAsync(CreateRoomRequest request, string userId)
    {
        if (string.IsNullOrEmpty(request.Title) || string.IsNullOrEmpty(request.VideoId))
            throw new ArgumentException("Title and VideoId are required");

        var video = await _videoRepository.GetByIdAsync(request.VideoId);
        if (video == null)
            throw new ArgumentException("Video not found");

        var room = new Room
        {
            Title = request.Title,
            Code = GenerateRoomCode(),
            VideoId = request.VideoId,
            HostId = userId,
            MaxMembers = Math.Max(1, Math.Min(50, request.MaxMembers)),
            CurrentPosition = TimeSpan.Zero,
            IsPlaying = false,
            IsActive = true,
            CreatedAt = DateTime.UtcNow
        };

        await _roomRepository.CreateAsync(room);

        // Add host as first member
        var hostMember = new RoomMember
        {
            RoomId = room.Id,
            UserId = userId,
            JoinedAt = DateTime.UtcNow,
            IsActive = true
        };
        await _roomMemberRepository.CreateAsync(hostMember);

        return await MapToRoomDto(room, video);
    }

    public async Task<IEnumerable<RoomDto>> GetActiveRoomsAsync()
    {
        var rooms = await _roomRepository.GetActiveRoomsAsync();
        var roomDtos = new List<RoomDto>();

        foreach (var room in rooms)
        {
            var video = await _videoRepository.GetByIdAsync(room.VideoId);
            if (video != null)
            {
                roomDtos.Add(await MapToRoomDto(room, video));
            }
        }

        return roomDtos;
    }

    public async Task<RoomDto?> JoinRoomByCodeAsync(string code, string userId, string connectionId)
    {
        if (string.IsNullOrEmpty(code)) return null;

        var room = await _roomRepository.GetByCodeAsync(code);
        if (room == null) return null;

        // Check if room is full
        var activeMembers = await _roomMemberRepository.FindAsync(m => m.RoomId == room.Id && m.IsActive);
        if (activeMembers.Count() >= room.MaxMembers)
            throw new InvalidOperationException("Room is full");

        // Check if user already in room
        var existingMember = await _roomMemberRepository.FindOneAsync(m => m.RoomId == room.Id && m.UserId == userId && m.IsActive);
        if (existingMember == null)
        {
            var member = new RoomMember
            {
                RoomId = room.Id,
                UserId = userId,
                ConnectionId = connectionId,
                JoinedAt = DateTime.UtcNow,
                IsActive = true
            };
            await _roomMemberRepository.CreateAsync(member);
        }
        else
        {
            // Update connection ID
            existingMember.ConnectionId = connectionId;
            await _roomMemberRepository.UpdateAsync(existingMember.Id, existingMember);
        }

        var video = await _videoRepository.GetByIdAsync(room.VideoId);
        return video != null ? await MapToRoomDto(room, video) : null;
    }

    public async Task<bool> LeaveRoomAsync(string roomId, string userId)
    {
        var member = await _roomMemberRepository.FindOneAsync(m => m.RoomId == roomId && m.UserId == userId && m.IsActive);
        if (member == null) return false;

        member.IsActive = false;
        member.LeftAt = DateTime.UtcNow;
        return await _roomMemberRepository.UpdateAsync(member.Id, member);
    }

    public async Task<bool> EndRoomAsync(string roomId, string userId)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null || room.HostId != userId) return false;

        return await _roomRepository.EndRoomAsync(roomId);
    }

    public async Task<RoomDto?> GetRoomByIdAsync(string roomId)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null) return null;

        var video = await _videoRepository.GetByIdAsync(room.VideoId);
        return video != null ? await MapToRoomDto(room, video) : null;
    }

    public async Task<bool> UpdatePlaybackStateAsync(string roomId, TimeSpan position, bool isPlaying)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null) return false;

        room.CurrentPosition = position;
        room.IsPlaying = isPlaying;
        return await _roomRepository.UpdateAsync(roomId, room);
    }
    public async Task<RoomDto?> JoinRoomAsync(string roomId, string userId, string connectionId)
    {
        var room = await _roomRepository.GetByIdAsync(roomId);
        if (room == null) return null;

        // Check if full
        var activeMembers = await _roomMemberRepository.FindAsync(m => m.RoomId == room.Id && m.IsActive);
        if (activeMembers.Count() >= room.MaxMembers)
            throw new InvalidOperationException("Room is full");

        var existingMember = await _roomMemberRepository.FindOneAsync(m => m.RoomId == room.Id && m.UserId == userId && m.IsActive);
        if (existingMember == null)
        {
            var member = new RoomMember
            {
                RoomId = room.Id,
                UserId = userId,
                ConnectionId = connectionId,
                JoinedAt = DateTime.UtcNow,
                IsActive = true
            };
            await _roomMemberRepository.CreateAsync(member);
        }
        else
        {
            existingMember.ConnectionId = connectionId;
            await _roomMemberRepository.UpdateAsync(existingMember.Id, existingMember);
        }

        var video = await _videoRepository.GetByIdAsync(room.VideoId);
        return video != null ? await MapToRoomDto(room, video) : null;
    }


    private async Task<RoomDto> MapToRoomDto(Room room, Entities.Video video)
    {
        var memberCount = await _roomMemberRepository.CountAsync(m => m.RoomId == room.Id && m.IsActive);

        return new RoomDto
        {
            Id = room.Id,
            Title = room.Title,
            Code = room.Code,
            VideoId = room.VideoId,
            HostId = room.HostId,
            MaxMembers = room.MaxMembers,
            CurrentMemberCount = (int)memberCount,
            CurrentPosition = room.CurrentPosition,
            IsPlaying = room.IsPlaying,
            CreatedAt = room.CreatedAt,
            Video = new VideoDto
            {
                Id = video.Id,
                Title = video.Title,
                Description = video.Description,
                Tags = video.Tags,
                Duration = video.Duration,
                ThumbnailUrl = video.ThumbnailUrl,
                VideoUrl = video.VideoUrl,
                OwnerId = video.OwnerId,
                CreatedAt = video.CreatedAt,
                ViewCount = video.ViewCount,
                Resolution = video.Resolution
            }
        };
    }

    private static string GenerateRoomCode()
    {
        const string chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        var random = new Random();
        return new string(Enumerable.Repeat(chars, 6).Select(s => s[random.Next(s.Length)]).ToArray());
    }
}