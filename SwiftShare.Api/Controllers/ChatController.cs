using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class ChatController : ControllerBase
{
    private readonly IChatService _chatService;

    public ChatController(IChatService chatService)
    {
        _chatService = chatService;
    }

    private string GetCurrentUserId()
    {
        return User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? User.FindFirst("sub")?.Value ?? "anonymous";
    }

    private string GetCurrentUserName()
    {
        return User.FindFirst(ClaimTypes.Name)?.Value ?? User.FindFirst("name")?.Value ?? "Anonymous";
    }

    /// <summary>
    /// Send a message to a room
    /// </summary>
    [HttpPost("send")]
    public async Task<ActionResult<MessageDto>> SendMessage([FromBody] SendMessageRequest request)
    {
        try
        {
            if (string.IsNullOrEmpty(request.RoomId) || string.IsNullOrEmpty(request.Content))
                return BadRequest(new { message = "RoomId and Content are required" });

            var userId = GetCurrentUserId();
            var userName = GetCurrentUserName();

            var message = await _chatService.SendMessageAsync(request.RoomId, userId, userName, request.Content);

            return CreatedAtAction(
                nameof(GetRoomMessages),
                new { roomId = request.RoomId },
                message);
        }
        catch (ArgumentException ex)
        {
            return BadRequest(new { message = ex.Message });
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }

    /// <summary>
    /// Get last N messages of a room
    /// </summary>
    [HttpGet("{roomId}")]
    public async Task<ActionResult<IEnumerable<MessageDto>>> GetRoomMessages(
        string roomId,
        [FromQuery] int limit = 50)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId))
                return BadRequest(new { message = "RoomId is required" });

            if (limit <= 0 || limit > 100)
                limit = 50;

            var messages = await _chatService.GetRoomMessagesAsync(roomId, limit);
            return Ok(messages);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Get messages with pagination
    /// </summary>
    [HttpGet("{roomId}/messages")]
    public async Task<ActionResult<IEnumerable<MessageDto>>> GetRoomMessagesWithPagination(
        string roomId,
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 20)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId))
                return BadRequest(new { message = "RoomId is required" });

            if (page <= 0) page = 1;
            if (pageSize <= 0 || pageSize > 100) pageSize = 20;

            var messages = await _chatService.GetRoomMessagesWithPaginationAsync(roomId, page, pageSize);
            return Ok(messages);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }
}

/// <summary>
/// Request model for sending a message
/// </summary>
public class SendMessageRequest
{
    public string RoomId { get; set; } = string.Empty;
    public string Content { get; set; } = string.Empty;
    public string MessageType { get; set; } = "Text";
}