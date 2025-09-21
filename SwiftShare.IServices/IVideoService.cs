using SwiftShare.Entities;

namespace SwiftShare.IServices;

public interface IVideoService
{
    Task<IEnumerable<VideoDto>> SearchVideosAsync(string? query, string? tag, int page = 1, int pageSize = 20);
    Task<VideoDto?> GetVideoByIdAsync(string videoId);
    Task<bool> IncrementViewCountAsync(string videoId);

    // ✅ CRUD methods
    Task<VideoDto> CreateVideoAsync(CreateVideoRequest request, string ownerId);
    Task<VideoDto?> UpdateVideoAsync(string videoId, UpdateVideoRequest request, string userId);
    Task<bool> DeleteVideoAsync(string videoId, string userId);
}

public class VideoDto
{
    public string Id { get; set; } = string.Empty;
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public List<string> Tags { get; set; } = new();
    public TimeSpan Duration { get; set; }
    public string ThumbnailUrl { get; set; } = string.Empty;
    public string VideoUrl { get; set; } = string.Empty;
    public string OwnerId { get; set; } = string.Empty;
    public DateTime CreatedAt { get; set; }
    public int ViewCount { get; set; }
    public string Resolution { get; set; } = string.Empty;
}

// ✅ DTO for creating a new video
public class CreateVideoRequest
{
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public List<string> Tags { get; set; } = new();
    public double DurationSeconds { get; set; }
    public string ThumbnailUrl { get; set; } = string.Empty;
    public string VideoUrl { get; set; } = string.Empty;
    public long FileSize { get; set; }
    public string Resolution { get; set; } = string.Empty;
}

// ✅ DTO for updating video metadata
public class UpdateVideoRequest
{
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public List<string> Tags { get; set; } = new();
    public string ThumbnailUrl { get; set; } = string.Empty;
}
