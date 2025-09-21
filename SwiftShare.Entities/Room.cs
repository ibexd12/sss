using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace SwiftShare.Entities;

public class Room
{
    [BsonId]
    [BsonRepresentation(BsonType.ObjectId)]
    public string Id { get; set; } = string.Empty;

    [BsonElement("title")]
    public string Title { get; set; } = string.Empty;

    [BsonElement("code")]
    public string Code { get; set; } = string.Empty;

    [BsonElement("videoId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string VideoId { get; set; } = string.Empty;

    [BsonElement("hostId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string HostId { get; set; } = string.Empty;

    [BsonElement("maxMembers")]
    public int MaxMembers { get; set; } = 10;

    [BsonElement("currentPosition")]
    public TimeSpan CurrentPosition { get; set; }

    [BsonElement("isPlaying")]
    public bool IsPlaying { get; set; }

    [BsonElement("isActive")]
    public bool IsActive { get; set; } = true;

    [BsonElement("createdAt")]
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [BsonElement("endedAt")]
    public DateTime? EndedAt { get; set; }
}