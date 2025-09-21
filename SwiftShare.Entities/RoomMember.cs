using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace SwiftShare.Entities;

public class RoomMember
{
    [BsonId]
    [BsonRepresentation(BsonType.ObjectId)]
    public string Id { get; set; } = string.Empty;

    [BsonElement("roomId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string RoomId { get; set; } = string.Empty;

    [BsonElement("userId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string UserId { get; set; } = string.Empty;

    [BsonElement("connectionId")]
    public string ConnectionId { get; set; } = string.Empty;

    [BsonElement("joinedAt")]
    public DateTime JoinedAt { get; set; } = DateTime.UtcNow;

    [BsonElement("leftAt")]
    public DateTime? LeftAt { get; set; }

    [BsonElement("isActive")]
    public bool IsActive { get; set; } = true;
}