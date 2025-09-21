using System.Security.Claims;
using System.Text.Encodings.Web;
using Microsoft.AspNetCore.Authentication;
using Microsoft.Extensions.Options;

namespace SwiftShare.Api.Middleware;

public class JwtAuthenticationMiddleware
{
    private readonly RequestDelegate _next;

    public JwtAuthenticationMiddleware(RequestDelegate next)
    {
        _next = next;
    }

    public async Task InvokeAsync(HttpContext context)
    {
        var authHeader = context.Request.Headers.Authorization.FirstOrDefault();

        if (!string.IsNullOrEmpty(authHeader) && authHeader.StartsWith("Bearer "))
        {
            var token = authHeader.Substring("Bearer ".Length).Trim();

            // For demo purposes - accept any non-empty Bearer token
            if (!string.IsNullOrEmpty(token))
            {
                var claims = new[]
                {
                    new Claim(ClaimTypes.NameIdentifier, "user123"),
                    new Claim(ClaimTypes.Name, "DemoUser"),
                    new Claim("sub", "user123"),
                    new Claim("name", "Demo User")
                };

                var identity = new ClaimsIdentity(claims, "Bearer");
                context.User = new ClaimsPrincipal(identity);
            }
        }

        await _next(context);
    }
}