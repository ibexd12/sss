using MongoDB.Driver;
using SwiftShare.DAL.Context;
using SwiftShare.Entities;
using System.Linq.Expressions;

namespace SwiftShare.DAL.Repositories;

public class MongoRepository<T> : IMongoRepository<T> where T : class
{
    protected readonly IMongoCollection<T> _collection;

    // Default constructor (auto-detects collection name)
    public MongoRepository(MongoContext context)
    {
        var collectionName = typeof(T).Name.ToLowerInvariant() + "s";

        // Map entity types to collection names
        collectionName = typeof(T).Name switch
        {
            nameof(User) => "users",
            nameof(Video) => "videos",
            nameof(Room) => "rooms",
            nameof(RoomMember) => "roomMembers",
            nameof(Message) => "messages",
            nameof(PeerSession) => "peerSessions",
            _ => collectionName
        };

        _collection = context.GetCollection<T>(collectionName);
    }

    // 🔥 Overloaded constructor (explicit collection name support)
    public MongoRepository(MongoContext context, string collectionName)
    {
        _collection = context.GetCollection<T>(collectionName);
    }

    public virtual async Task<T?> GetByIdAsync(string id)
    {
        var filter = Builders<T>.Filter.Eq("_id", id);
        return await _collection.Find(filter).FirstOrDefaultAsync();
    }

    public virtual async Task<IEnumerable<T>> GetAllAsync()
    {
        return await _collection.Find(_ => true).ToListAsync();
    }

    public virtual async Task<IEnumerable<T>> FindAsync(Expression<Func<T, bool>> predicate)
    {
        return await _collection.Find(predicate).ToListAsync();
    }

    public virtual async Task<T?> FindOneAsync(Expression<Func<T, bool>> predicate)
    {
        return await _collection.Find(predicate).FirstOrDefaultAsync();
    }

    public virtual async Task<T> CreateAsync(T entity)
    {
        await _collection.InsertOneAsync(entity);
        return entity;
    }

    public virtual async Task<bool> UpdateAsync(string id, T entity)
    {
        var filter = Builders<T>.Filter.Eq("_id", id);
        var result = await _collection.ReplaceOneAsync(filter, entity);
        return result.ModifiedCount > 0;
    }

    public virtual async Task<bool> DeleteAsync(string id)
    {
        var filter = Builders<T>.Filter.Eq("_id", id);
        var result = await _collection.DeleteOneAsync(filter);
        return result.DeletedCount > 0;
    }

    public virtual async Task<long> CountAsync(Expression<Func<T, bool>>? predicate = null)
    {
        return predicate == null
            ? await _collection.CountDocumentsAsync(_ => true)
            : await _collection.CountDocumentsAsync(predicate);
    }

    public virtual async Task<IEnumerable<T>> GetPagedAsync(int skip, int limit, Expression<Func<T, bool>>? filter = null)
    {
        var query = filter == null ? _collection.Find(_ => true) : _collection.Find(filter);
        return await query.Skip(skip).Limit(limit).ToListAsync();
    }
}
