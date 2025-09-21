    using SwiftShare.DAL.Repositories;
    using SwiftShare.Entities;
    using SwiftShare.IServices;

    namespace SwiftShare.Services;

    public class VideoService : IVideoService
    {
        private readonly IVideoRepository _videoRepository;

        public VideoService(IVideoRepository videoRepository)
        {
            _videoRepository = videoRepository;
        }

        public async Task<IEnumerable<VideoDto>> SearchVideosAsync(string? query, string? tag, int page = 1, int pageSize = 20)
        {
            var skip = (page - 1) * pageSize;
            var videos = await _videoRepository.SearchAsync(query, tag, skip, pageSize);

            return videos.Select(MapToDto);
        }

        public async Task<VideoDto?> GetVideoByIdAsync(string videoId)
        {
            if (string.IsNullOrEmpty(videoId)) return null;

            var video = await _videoRepository.GetByIdAsync(videoId);
            return video != null ? MapToDto(video) : null;
        }

        public async Task<bool> IncrementViewCountAsync(string videoId)
        {
            if (string.IsNullOrEmpty(videoId)) return false;
            return await _videoRepository.IncrementViewCountAsync(videoId);
        }

        // ✅ Create
        public async Task<VideoDto> CreateVideoAsync(CreateVideoRequest request, string ownerId)
        {
            if (string.IsNullOrEmpty(request.Title) || string.IsNullOrEmpty(request.VideoUrl))
                throw new ArgumentException("Title and VideoUrl are required");

            var video = new Video
            {
                Title = request.Title,
                Description = request.Description,
                Tags = request.Tags,
                Duration = TimeSpan.FromSeconds(request.DurationSeconds),
                ThumbnailUrl = request.ThumbnailUrl,
                VideoUrl = request.VideoUrl,
                OwnerId = ownerId,
                CreatedAt = DateTime.UtcNow,
                ViewCount = 0,
                Resolution = request.Resolution
            };

            await _videoRepository.CreateAsync(video);
            return MapToDto(video);
        }

        // ✅ Update
        public async Task<VideoDto?> UpdateVideoAsync(string videoId, UpdateVideoRequest request, string userId)
        {
            var video = await _videoRepository.GetByIdAsync(videoId);
            if (video == null || video.OwnerId != userId)
                return null;

            video.Title = request.Title;
            video.Description = request.Description;
            video.Tags = request.Tags;
            video.ThumbnailUrl = request.ThumbnailUrl;

            var success = await _videoRepository.UpdateAsync(videoId, video);
            return success ? MapToDto(video) : null;
        }

        // ✅ Delete
        public async Task<bool> DeleteVideoAsync(string videoId, string userId)
        {
            var video = await _videoRepository.GetByIdAsync(videoId);
            if (video == null || video.OwnerId != userId)
                return false;

            return await _videoRepository.DeleteAsync(videoId);
        }

        // ✅ Helper mapper
        private static VideoDto MapToDto(Video video)
        {
            return new VideoDto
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
            };
        }
    }
