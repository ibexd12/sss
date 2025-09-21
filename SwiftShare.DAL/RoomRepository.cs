using MongoDB.Driver;
using SwiftShare.DAL.Context;
using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public class RoomRepository : MongoRepository<Room>, IRoomRepository
{
    public RoomRepository(MongoContext context) : base(context, "rooms") { }

    public async Task<IEnumerable<Room>> GetActiveRoomsAsync()
    {
        return await _collection.Find(r => r.IsActive)
            .SortByDescending(r => r.CreatedAt)
            .ToListAsync();
    }

    public async Task<Room?> GetByCodeAsync(string code)
    {
        return await _collection.Find(r => r.Code == code && r.IsActive)
            .FirstOrDefaultAsync();
    }

    public async Task<bool> EndRoomAsync(string roomId)
    {
        var filter = Builders<Room>.Filter.Eq(r => r.Id, roomId);
        var update = Builders<Room>.Update
            .Set(r => r.IsActive, false)
            .Set(r => r.EndedAt, DateTime.UtcNow);

        var result = await _collection.UpdateOneAsync(filter, update);
        return result.ModifiedCount > 0;
    }
}