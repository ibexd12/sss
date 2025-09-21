using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using SwiftShare.IServices;
using System.Security.Claims;

namespace SwiftShare.Api.Controllers;

[ApiController]
[Route("api/[controller]")]

public class VideosController : ControllerBase
{
	private readonly IVideoService _videoService;

	public VideosController(IVideoService videoService)
	{
		_videoService = videoService;
	}

	private string GetCurrentUserId()
	{
		return User.FindFirst(ClaimTypes.NameIdentifier)?.Value ??
			   User.FindFirst("sub")?.Value ??
			   "anonymous";
	}

	/// <summary>
	/// Get videos with optional search and pagination
	/// </summary>
	[HttpGet]
	public async Task<ActionResult<IEnumerable<VideoDto>>> GetVideos(
		[FromQuery] string? query = null,
		[FromQuery] string? tag = null,
		[FromQuery] int page = 1,
		[FromQuery] int pageSize = 20)
	{
		var videos = await _videoService.SearchVideosAsync(query, tag, page, pageSize);
		return Ok(videos);
	}

	/// <summary>
	/// Search videos by query string
	/// </summary>
	[HttpGet("search")]
	public async Task<ActionResult<IEnumerable<VideoDto>>> SearchVideos(
		[FromQuery] string query,
		[FromQuery] int page = 1,
		[FromQuery] int pageSize = 20)
	{
		if (string.IsNullOrEmpty(query))
			return BadRequest(new { message = "Query parameter is required" });

		var videos = await _videoService.SearchVideosAsync(query, null, page, pageSize);
		return Ok(videos);
	}

	/// <summary>
	/// Get video by ID and increment view count
	/// </summary>
	[HttpGet("{id}")]
	public async Task<ActionResult<VideoDto>> GetVideo(string id)
	{
		var video = await _videoService.GetVideoByIdAsync(id);
		if (video == null)
			return NotFound(new { message = "Video not found" });

		await _videoService.IncrementViewCountAsync(id);
		return Ok(video);
	}

	/// <summary>
	/// Create/upload a new video
	/// </summary>
	[HttpPost]
	public async Task<ActionResult<VideoDto>> CreateVideo([FromBody] CreateVideoRequest request)
	{
		var userId = GetCurrentUserId();
		var video = await _videoService.CreateVideoAsync(request, userId);

		return CreatedAtAction(nameof(GetVideo), new { id = video.Id }, video);
	}

	/// <summary>
	/// Update video metadata
	/// </summary>
	[HttpPut("{id}")]
	public async Task<ActionResult<VideoDto>> UpdateVideo(string id, [FromBody] UpdateVideoRequest request)
	{
		var userId = GetCurrentUserId();
		var updatedVideo = await _videoService.UpdateVideoAsync(id, request, userId);

		if (updatedVideo == null)
			return NotFound(new { message = "Video not found or unauthorized" });

		return Ok(updatedVideo);
	}

	/// <summary>
	/// Delete video (owner only)
	/// </summary>
	[HttpDelete("{id}")]
	public async Task<ActionResult> DeleteVideo(string id)
	{
		var userId = GetCurrentUserId();
		var success = await _videoService.DeleteVideoAsync(id, userId);

		if (!success)
			return NotFound(new { message = "Video not found or unauthorized" });

		return NoContent();
	}


}
