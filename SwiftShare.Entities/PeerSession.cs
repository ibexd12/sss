using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace SwiftShare.Entities;

public class PeerSession
{
    [BsonId]
    [BsonRepresentation(BsonType.ObjectId)]
    public string Id { get; set; } = string.Empty;

    [BsonElement("roomId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string RoomId { get; set; } = string.Empty;

    [BsonElement("peerId")]
    public string PeerId { get; set; } = string.Empty;

    [BsonElement("userId")]
    [BsonRepresentation(BsonType.ObjectId)]
    public string UserId { get; set; } = string.Empty;

    [BsonElement("connectionId")]
    public string ConnectionId { get; set; } = string.Empty;

    [BsonElement("availableSegments")]
    public List<string> AvailableSegments { get; set; } = new();

    [BsonElement("bandwidth")]
    public double Bandwidth { get; set; }

    [BsonElement("lastSeen")]
    public DateTime LastSeen { get; set; } = DateTime.UtcNow;

    [BsonElement("isActive")]
    public bool IsActive { get; set; } = true;
}