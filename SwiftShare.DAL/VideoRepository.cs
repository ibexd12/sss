using MongoDB.Driver;
using SwiftShare.DAL.Context;
using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public class VideoRepository : MongoRepository<Video>, IVideoRepository
{
    public VideoRepository(MongoContext context) : base(context, "videos") { }

    public async Task<IEnumerable<Video>> SearchAsync(string? query, string? tag, int skip, int limit)
    {
        var filterBuilder = Builders<Video>.Filter;
        var filters = new List<FilterDefinition<Video>>();

        if (!string.IsNullOrEmpty(query))
        {
            var titleFilter = filterBuilder.Regex(v => v.Title, new MongoDB.Bson.BsonRegularExpression(query, "i"));
            var descFilter = filterBuilder.Regex(v => v.Description, new MongoDB.Bson.BsonRegularExpression(query, "i"));
            filters.Add(filterBuilder.Or(titleFilter, descFilter));
        }

        if (!string.IsNullOrEmpty(tag))
        {
            filters.Add(filterBuilder.AnyIn(v => v.Tags, new[] { tag }));
        }

        var combinedFilter = filters.Count > 0 ? filterBuilder.And(filters) : filterBuilder.Empty;

        return await _collection.Find(combinedFilter)
            .Skip(skip)
            .Limit(limit)
            .SortByDescending(v => v.CreatedAt)
            .ToListAsync();
    }

    public async Task<bool> IncrementViewCountAsync(string videoId)
    {
        var filter = Builders<Video>.Filter.Eq(v => v.Id, videoId);
        var update = Builders<Video>.Update.Inc(v => v.ViewCount, 1);
        var result = await _collection.UpdateOneAsync(filter, update);
        return result.ModifiedCount > 0;
    }
}