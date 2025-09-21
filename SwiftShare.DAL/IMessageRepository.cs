using SwiftShare.Entities;

namespace SwiftShare.DAL.Repositories;

public interface IMessageRepository : IMongoRepository<Message>
{
    Task<IEnumerable<Message>> GetRoomMessagesAsync(string roomId, int limit = 50);
}