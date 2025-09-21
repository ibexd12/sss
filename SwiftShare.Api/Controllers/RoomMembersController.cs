using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
[Authorize]
public class RoomMembersController : ControllerBase
{
    private readonly IRoomMemberService _roomMemberService;

    public RoomMembersController(IRoomMemberService roomMemberService)
    {
        _roomMemberService = roomMemberService;
    }

    private string GetCurrentUserId()
    {
        return User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? User.FindFirst("sub")?.Value ?? "anonymous";
    }

    /// <summary>
    /// Get all active members of a room
    /// </summary>
    [HttpGet("{roomId}")]
    public async Task<ActionResult<IEnumerable<RoomMemberDto>>> GetRoomMembers(string roomId)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId))
                return BadRequest(new { message = "RoomId is required" });

            var members = await _roomMemberService.GetRoomMembersAsync(roomId);
            return Ok(members);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Get active member count for a room
    /// </summary>
    [HttpGet("{roomId}/count")]
    public async Task<ActionResult<RoomMemberCountDto>> GetRoomMemberCount(string roomId)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId))
                return BadRequest(new { message = "RoomId is required" });

            var count = await _roomMemberService.GetActiveRoomMemberCountAsync(roomId);
            return Ok(new RoomMemberCountDto
            {
                RoomId = roomId,
                ActiveMemberCount = count,
                Timestamp = DateTime.UtcNow
            });
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Update member status (active/inactive)
    /// </summary>
    [HttpPut("{roomId}/{userId}/status")]
    public async Task<ActionResult> UpdateMemberStatus(
        string roomId,
        string userId,
        [FromBody] UpdateMemberStatusRequest request)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId) || string.IsNullOrEmpty(userId))
                return BadRequest(new { message = "RoomId and UserId are required" });

            var currentUserId = GetCurrentUserId();
            var success = await _roomMemberService.UpdateMemberStatusAsync(roomId, userId, request.IsActive, currentUserId);

            if (!success)
                return NotFound(new { message = "Room member not found or unauthorized" });

            return Ok(new { message = "Member status updated successfully" });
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
    /// Get member details
    /// </summary>
    [HttpGet("{roomId}/{userId}")]
    public async Task<ActionResult<RoomMemberDto>> GetRoomMember(string roomId, string userId)
    {
        try
        {
            if (string.IsNullOrEmpty(roomId) || string.IsNullOrEmpty(userId))
                return BadRequest(new { message = "RoomId and UserId are required" });

            var member = await _roomMemberService.GetRoomMemberAsync(roomId, userId);
            if (member == null)
                return NotFound(new { message = "Room member not found" });

            return Ok(member);
        }
        catch (Exception ex)
        {
            return BadRequest(new { message = ex.Message });
        }
    }

    /// <summary>
    /// Remove member from room (host only)
    /// </summary>
    [HttpDelete("{roomId}/{userId}")]
    public async Task<ActionResult> RemoveRoomMember(string roomId, string userId)
    {
        try
        {
            var currentUserId = GetCurrentUserId();
            var success = await _roomMemberService.RemoveRoomMemberAsync(roomId, userId, currentUserId);

            if (!success)
                return NotFound(new { message = "Room member not found or unauthorized" });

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
}

/// <summary>
/// Request model for updating member status
/// </summary>
public class UpdateMemberStatusRequest
{
    public bool IsActive { get; set; }
}

/// <summary>
/// DTO for room member count
/// </summary>
public class RoomMemberCountDto
{
    public string RoomId { get; set; } = string.Empty;
    public int ActiveMemberCount { get; set; }
    public DateTime Timestamp { get; set; }
}