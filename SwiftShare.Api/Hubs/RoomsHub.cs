using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.SignalR;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Hubs;

[Authorize]
public class RoomsHub : Hub
{
    private readonly IRoomService _roomService;
    private readonly IChatService _chatService;

    public RoomsHub(IRoomService roomService, IChatService chatService)
    {
        _roomService = roomService;
        _chatService = chatService;
    }

    private string GetCurrentUserId()
    {
        return Context.User?.FindFirst(ClaimTypes.NameIdentifier)?.Value ??
               Context.User?.FindFirst("sub")?.Value ??
               "anonymous";
    }

    private string GetCurrentUserName()
    {
        return Context.User?.FindFirst(ClaimTypes.Name)?.Value ??
               Context.User?.FindFirst("name")?.Value ??
               "Anonymous";
    }

    public async Task JoinRoom(string roomId)
    {
        await Groups.AddToGroupAsync(Context.ConnectionId, $"room_{roomId}");

        var userId = GetCurrentUserId();
        var userName = GetCurrentUserName();

        // Notify others in the room
        await Clients.Group($"room_{roomId}").SendAsync("MemberJoined", new
        {
            UserId = userId,
            UserName = userName,
            ConnectionId = Context.ConnectionId,
            Timestamp = DateTime.UtcNow
        });

        // Send system message
        try
        {
            await _chatService.SendMessageAsync(roomId, "system", "System", $"{userName} joined the room");
        }
        catch
        {
            // Log error but don't fail the join
        }
    }

    public async Task LeaveRoom(string roomId)
    {
        await Groups.RemoveFromGroupAsync(Context.ConnectionId, $"room_{roomId}");

        var userId = GetCurrentUserId();
        var userName = GetCurrentUserName();

        // Update room membership
        await _roomService.LeaveRoomAsync(roomId, userId);

        // Notify others in the room
        await Clients.Group($"room_{roomId}").SendAsync("MemberLeft", new
        {
            UserId = userId,
            UserName = userName,
            ConnectionId = Context.ConnectionId,
            Timestamp = DateTime.UtcNow
        });

        // Send system message
        try
        {
            await _chatService.SendMessageAsync(roomId, "system", "System", $"{userName} left the room");
        }
        catch
        {
            // Log error but don't fail the leave
        }
    }

    public async Task SyncPlayback(string roomId, double position, bool isPlaying)
    {
        // Update room state
        var timeSpan = TimeSpan.FromSeconds(position);
        await _roomService.UpdatePlaybackStateAsync(roomId, timeSpan, isPlaying);

        // Broadcast to all clients in room except sender
        await Clients.GroupExcept($"room_{roomId}", Context.ConnectionId).SendAsync("PlaybackSync", new
        {
            Position = position,
            IsPlaying = isPlaying,
            Timestamp = DateTime.UtcNow
        });
    }

    public async Task SendMessage(string roomId, string content)
    {
        if (string.IsNullOrWhiteSpace(content)) return;

        var userId = GetCurrentUserId();
        var userName = GetCurrentUserName();

        try
        {
            var message = await _chatService.SendMessageAsync(roomId, userId, userName, content);

            // Broadcast message to all clients in room
            await Clients.Group($"room_{roomId}").SendAsync("NewMessage", new
            {
                message.Id,
                message.SenderId,
                message.SenderName,
                message.Content,
                message.Timestamp,
                message.MessageType
            });
        }
        catch (Exception ex)
        {
            await Clients.Caller.SendAsync("MessageError", new { message = "Failed to send message", error = ex.Message });
        }
    }

    public override async Task OnDisconnectedAsync(Exception? exception)
    {
        // Clean up any room memberships for this connection
        // This is a simplified approach - in production you might want to store connection-to-room mappings
        await base.OnDisconnectedAsync(exception);
    }
}