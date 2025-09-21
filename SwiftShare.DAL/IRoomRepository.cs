using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public interface IRoomRepository : IMongoRepository<Room>
{
    Task<IEnumerable<Room>> GetActiveRoomsAsync();
    Task<Room?> GetByCodeAsync(string code);
    Task<bool> EndRoomAsync(string roomId);
}