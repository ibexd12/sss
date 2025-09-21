using Microsoft.AspNetCore.SignalR;
using SwiftShare.DAL.Repositories;
using SwiftShare.Entities;
using SwiftShare.IServices;

namespace SwiftShare.Services;

public class SignalingService : ISignalingService
{
    private readonly IMongoRepository<PeerSession> _peerSessionRepository;
    private readonly IHubContext<SignalingHub> _hubContext;

    public SignalingService(IMongoRepository<PeerSession> peerSessionRepository, IHubContext<SignalingHub> hubContext)
    {
        _peerSessionRepository = peerSessionRepository;
        _hubContext = hubContext;
    }

    public async Task HandleOfferAsync(string fromConnectionId, string toConnectionId, string offer)
    {
        await _hubContext.Clients.Client(toConnectionId).SendAsync("ReceiveOffer", fromConnectionId, offer);
    }

    public async Task HandleAnswerAsync(string fromConnectionId, string toConnectionId, string answer)
    {
        await _hubContext.Clients.Client(toConnectionId).SendAsync("ReceiveAnswer", fromConnectionId, answer);
    }

    public async Task HandleIceCandidateAsync(string fromConnectionId, string toConnectionId, string candidate)
    {
        await _hubContext.Clients.Client(toConnectionId).SendAsync("ReceiveIceCandidate", fromConnectionId, candidate);
    }

    public async Task RegisterPeerAsync(string roomId, string peerId, string userId, string connectionId)
    {
        var existingPeer = await _peerSessionRepository.FindOneAsync(p => p.PeerId == peerId);
        if (existingPeer != null)
        {
            existingPeer.ConnectionId = connectionId;
            existingPeer.LastSeen = DateTime.UtcNow;
            existingPeer.IsActive = true;
            await _peerSessionRepository.UpdateAsync(existingPeer.Id, existingPeer);
        }
        else
        {
            var peerSession = new PeerSession
            {
                RoomId = roomId,
                PeerId = peerId,
                UserId = userId,
                ConnectionId = connectionId,
                LastSeen = DateTime.UtcNow,
                IsActive = true
            };
            await _peerSessionRepository.CreateAsync(peerSession);
        }

        // Notify other peers about new peer
        await _hubContext.Clients.Group($"room_{roomId}").SendAsync("PeerJoined", peerId, connectionId);
    }

    public async Task UnregisterPeerAsync(string peerId)
    {
        var peer = await _peerSessionRepository.FindOneAsync(p => p.PeerId == peerId);
        if (peer != null)
        {
            peer.IsActive = false;
            await _peerSessionRepository.UpdateAsync(peer.Id, peer);

            // Notify other peers
            await _hubContext.Clients.Group($"room_{peer.RoomId}").SendAsync("PeerLeft", peerId);
        }
    }

    public async Task UpdateSegmentAvailabilityAsync(string peerId, List<string> availableSegments)
    {
        var peer = await _peerSessionRepository.FindOneAsync(p => p.PeerId == peerId);
        if (peer != null)
        {
            peer.AvailableSegments = availableSegments;
            peer.LastSeen = DateTime.UtcNow;
            await _peerSessionRepository.UpdateAsync(peer.Id, peer);

            // Notify peers about segment availability
            await _hubContext.Clients.Group($"room_{peer.RoomId}").SendAsync("SegmentsAvailable", peerId, availableSegments);
        }
    }

    public async Task RequestSegmentAsync(string requesterPeerId, string segmentId)
    {
        var requester = await _peerSessionRepository.FindOneAsync(p => p.PeerId == requesterPeerId);
        if (requester == null) return;

        // Find peers who have this segment
        var peersWithSegment = await _peerSessionRepository.FindAsync(p =>
            p.RoomId == requester.RoomId &&
            p.IsActive &&
            p.AvailableSegments.Contains(segmentId) &&
            p.PeerId != requesterPeerId);

        var availablePeers = peersWithSegment.Take(3); // Limit to 3 peers for efficiency

        foreach (var peer in availablePeers)
        {
            await _hubContext.Clients.Client(peer.ConnectionId).SendAsync("SegmentRequested", requesterPeerId, segmentId);
        }
    }
}

// Forward declaration for SignalingHub
public class SignalingHub : Hub { }