using MongoDB.Driver;
using SwiftShare.DAL.Context;
using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public class MessageRepository : MongoRepository<Message>, IMessageRepository
{
    public MessageRepository(MongoContext context) : base(context, "messages") { }

    public async Task<IEnumerable<Message>> GetRoomMessagesAsync(string roomId, int limit = 50)
    {
        return await _collection.Find(m => m.RoomId == roomId)
            .SortByDescending(m => m.Timestamp)
            .Limit(limit)
            .ToListAsync();
    }
}