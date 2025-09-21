using Microsoft.AspNetCore.Authentication.JwtBearer;
using SwiftShare.Api.Hubs;
using SwiftShare.Api.Middleware;
using SwiftShare.DAL.Context;
using SwiftShare.DAL.Repositories;
using SwiftShare.IServices;
using SwiftShare.Services;
using SwiftShare.Entities;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddControllers();
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

// Configure MongoDB
builder.Services.Configure<MongoSettings>(
    builder.Configuration.GetSection("MongoDB"));

// Register MongoDB context
builder.Services.AddSingleton<MongoContext>();

// Register repositories
builder.Services.AddScoped<IVideoRepository, VideoRepository>();
builder.Services.AddScoped<IRoomRepository, RoomRepository>();
builder.Services.AddScoped<IMessageRepository, MessageRepository>();
builder.Services.AddScoped<IMongoRepository<RoomMember>, MongoRepository<RoomMember>>();
builder.Services.AddScoped<IMongoRepository<PeerSession>, MongoRepository<PeerSession>>();

// Register services
builder.Services.AddScoped<IVideoService, VideoService>();
builder.Services.AddScoped<IRoomService, RoomService>();
builder.Services.AddScoped<IChatService, ChatService>();
builder.Services.AddScoped<ISignalingService, SignalingService>();

// Add SignalR
builder.Services.AddSignalR();

// Add Authentication (simplified for demo)
builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        // For demo - this would be properly configured in production
        options.RequireHttpsMetadata = false;
        options.SaveToken = true;

        // Allow SignalR to use JWT from query string
        options.Events = new JwtBearerEvents
        {
            OnMessageReceived = context =>
            {
                var accessToken = context.Request.Query["access_token"];
                var path = context.HttpContext.Request.Path;

                if (!string.IsNullOrEmpty(accessToken) &&
                    (path.StartsWithSegments("/hubs")))
                {
                    context.Token = accessToken;
                }

                return Task.CompletedTask;
            }
        };
    });

builder.Services.AddAuthorization();

// Add CORS
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyMethod()
              .AllowAnyHeader();
    });

    options.AddPolicy("SignalR", policy =>
    {
        policy.WithOrigins("http://localhost:3000", "https://localhost:3000") // Add your frontend URLs
              .AllowAnyMethod()
              .AllowAnyHeader()
              .AllowCredentials();
    });
});

var app = builder.Build();

// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseCors("AllowAll");

// Use custom JWT middleware for demo
app.UseMiddleware<JwtAuthenticationMiddleware>();

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

// Map SignalR hubs
// Map SignalR hubs
app.MapHub<SwiftShare.Api.Hubs.RoomsHub>("/hubs/rooms").RequireCors("SignalR");
app.MapHub<SwiftShare.Api.Hubs.SignalingHub>("/hubs/signaling").RequireCors("SignalR");



app.Run();