using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class RoomsController : ControllerBase
{
    private readonly IRoomService _roomService;

    public RoomsController(IRoomService roomService)
    {
        _roomService = roomService;
    }

    private string GetCurrentUserId()
    {
        return User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? User.FindFirst("sub")?.Value ?? "anonymous";
    }

    /// <summary>
    /// Create a new room
    /// </summary>
    [HttpPost]
    public async Task<ActionResult<RoomDto>> CreateRoom([FromBody] CreateRoomRequest request)
    {
        try
        {
            var userId = GetCurrentUserId();
            var room = await _roomService.CreateRoomAsync(request, userId);

            return CreatedAtAction(
                nameof(GetRoom),
                new { id = room.Id },
                room);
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
    /// Get room details by ID
    /// </summary>
    [HttpGet("{id}")]
    public async Task<ActionResult<RoomDto>> GetRoom(string id)
    {
        try
        {
            var room = await _roomService.GetRoomByIdAsync(id);
            if (room == null)
                return NotFound(new { message = "Room not found" });

            return Ok(room);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Join a room by room ID
    /// </summary>
    [HttpPost("{roomId}/join")]
    public async Task<ActionResult<RoomDto>> JoinRoom(string roomId)
    {
        try
        {
            var userId = GetCurrentUserId();   // 👈 yeh line add karo
            var connectionId = Guid.NewGuid().ToString(); // temporary placeholder

            var room = await _roomService.JoinRoomAsync(roomId, userId, connectionId);

            if (room == null)
                return NotFound(new { message = "Room not found" });

            return Ok(room);
        }
        catch (InvalidOperationException ex)
        {
            return Conflict(new { message = ex.Message });
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }


    /// <summary>
    /// Leave a room
    /// </summary>
    [HttpPost("{roomId}/leave")]
    public async Task<ActionResult> LeaveRoom(string roomId)
    {
        try
        {
            var userId = GetCurrentUserId();
            var success = await _roomService.LeaveRoomAsync(roomId, userId);

            if (!success)
                return NotFound(new { message = "Room membership not found" });

            return Ok(new { message = "Left room successfully" });
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }

    /// <summary>
    /// End/delete a room (host only)
    /// </summary>
    [HttpDelete("{id}")]
    public async Task<ActionResult> DeleteRoom(string id)
    {
        try
        {
            var userId = GetCurrentUserId();
            var success = await _roomService.EndRoomAsync(id, userId);

            if (!success)
                return NotFound(new { message = "Room not found or unauthorized" });

            return NoContent();
        }
        catch (UnauthorizedAccessException ex)
        {
            return Forbid(ex.Message);
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }

    /// <summary>
    /// Get all active/live rooms
    /// </summary>
    [HttpGet("live")]
    public async Task<ActionResult<IEnumerable<RoomDto>>> GetLiveRooms()
    {
        try
        {
            var rooms = await _roomService.GetActiveRoomsAsync();
            return Ok(rooms);
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }

    /// <summary>
    /// Join room by code (alternative endpoint)
    /// </summary>
    [HttpPost("join")]
    public async Task<ActionResult<RoomDto>> JoinRoomByCode([FromBody] JoinRoomByCodeRequest request)
    {
        try
        {
            var userId = GetCurrentUserId();
            var room = await _roomService.JoinRoomByCodeAsync(request.Code, userId, "");

            if (room == null)
                return NotFound(new { message = "Room not found or invalid code" });

            return Ok(room);
        }
        catch (InvalidOperationException ex)
        {
            return Conflict(new { message = ex.Message });
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }

    /// <summary>
    /// Update playback state (position and playing status)
    /// </summary>
    [HttpPut("{id}/playback")]
    public async Task<ActionResult> UpdatePlaybackState(string id, [FromBody] UpdatePlaybackRequest request)
    {
        try
        {
            var success = await _roomService.UpdatePlaybackStateAsync(id, TimeSpan.FromSeconds(request.PositionSeconds), request.IsPlaying);

            if (!success)
                return NotFound(new { message = "Room not found" });

            return Ok(new { message = "Playback state updated successfully" });
        }
        catch (Exception ex)
        {
            return StatusCode(500, new { message = "Internal server error", details = ex.Message });
        }
    }
}

/// <summary>
/// Request model for joining room by code
/// </summary>
public class JoinRoomByCodeRequest
{
    public string Code { get; set; } = string.Empty;
}

/// <summary>
/// Request model for updating playback state
/// </summary>
public class UpdatePlaybackRequest
{
    public double PositionSeconds { get; set; }
    public bool IsPlaying { get; set; }
}