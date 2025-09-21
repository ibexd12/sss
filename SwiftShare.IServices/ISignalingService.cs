namespace SwiftShare.IServices;

public interface ISignalingService
{
    Task HandleOfferAsync(string fromConnectionId, string toConnectionId, string offer);
    Task HandleAnswerAsync(string fromConnectionId, string toConnectionId, string answer);
    Task HandleIceCandidateAsync(string fromConnectionId, string toConnectionId, string candidate);
    Task RegisterPeerAsync(string roomId, string peerId, string userId, string connectionId);
    Task UnregisterPeerAsync(string peerId);
    Task UpdateSegmentAvailabilityAsync(string peerId, List<string> availableSegments);
    Task RequestSegmentAsync(string requesterPeerId, string segmentId);
}