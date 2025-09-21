using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public interface IVideoRepository : IMongoRepository<Video>
{
	Task<IEnumerable<Video>> SearchAsync(string? query, string? tag, int skip, int limit);
	Task<bool> IncrementViewCountAsync(string videoId);
}