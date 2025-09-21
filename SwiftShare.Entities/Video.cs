using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace SwiftShare.Entities;

public class Video
{
    [BsonId]
    [BsonRepresentation(BsonType.ObjectId)]
    public string Id { get; set; } = string.Empty;

    [BsonElement("title")]
    public string Title { get; set; } = string.Empty;

    [BsonElement("description")]
    public string Description { get; set; } = string.Empty;

    [BsonElement("tags")]
    public List<string> Tags { get; set; } = new();

    [BsonElement("duration")]
    public TimeSpan Duration { get; set; }

    [BsonElement("thumbnailUrl")]
    public string ThumbnailUrl { get; set; } = string.Empty;

    [BsonElement("videoUrl")]
    public string VideoUrl { get; set; } = string.Empty;

    public string OwnerId { get; set; } = string.Empty;


    [BsonElement("createdAt")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [BsonElement("viewCount")]
    public int ViewCount { get; set; }

    [BsonElement("fileSize")]
    public long FileSize { get; set; }

    [BsonElement("resolution")]
    public string Resolution { get; set; } = string.Empty;
}