using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.SignalR;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Hubs;

[Authorize]
public class SignalingHub : Hub
{
    private readonly ISignalingService _signalingService;

    public SignalingHub(ISignalingService signalingService)
    {
        _signalingService = signalingService;
    }

    private string GetCurrentUserId()
    {
        return Context.User?.FindFirst(ClaimTypes.NameIdentifier)?.Value ??
               Context.User?.FindFirst("sub")?.Value ??
               "anonymous";
    }

    public async Task JoinRoom(string roomId, string peerId)
    {
        await Groups.AddToGroupAsync(Context.ConnectionId, $"room_{roomId}");

        var userId = GetCurrentUserId();
        await _signalingService.RegisterPeerAsync(roomId, peerId, userId, Context.ConnectionId);
    }

    public async Task LeaveRoom(string roomId, string peerId)
    {
        await Groups.RemoveFromGroupAsync(Context.ConnectionId, $"room_{roomId}");
        await _signalingService.UnregisterPeerAsync(peerId);
    }

    // WebRTC Signaling Methods
    public async Task SendOffer(string targetConnectionId, string offer)
    {
        await _signalingService.HandleOfferAsync(Context.ConnectionId, targetConnectionId, offer);
    }

    public async Task SendAnswer(string targetConnectionId, string answer)
    {
        await _signalingService.HandleAnswerAsync(Context.ConnectionId, targetConnectionId, answer);
    }

    public async Task SendIceCandidate(string targetConnectionId, string candidate)
    {
        await _signalingService.HandleIceCandidateAsync(Context.ConnectionId, targetConnectionId, candidate);
    }

    // P2P Coordination Methods
    public async Task IHaveSegments(string peerId, List<string> segmentIds)
    {
        await _signalingService.UpdateSegmentAvailabilityAsync(peerId, segmentIds);
    }

    public async Task NeedSegment(string peerId, string segmentId)
    {
        await _signalingService.RequestSegmentAsync(peerId, segmentId);
    }

    public override async Task OnDisconnectedAsync(Exception? exception)
    {
        // Clean up peer sessions
        await base.OnDisconnectedAsync(exception);
    }
}