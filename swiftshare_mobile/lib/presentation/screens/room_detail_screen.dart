import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import 'package:go_router/go_router.dart';

class RoomDetailScreen extends ConsumerStatefulWidget {
  final String roomId;

  const RoomDetailScreen({super.key, required this.roomId});

  @override
  ConsumerState<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends ConsumerState<RoomDetailScreen> {
  VideoPlayerController? _controller;
  bool _isLoading = true;
  bool _isHost = false;
  List<String> _members = [];

  @override
  void initState() {
    super.initState();
    _loadRoomData();
  }

  Future<void> _loadRoomData() async {
    try {
      // TODO: Load room data from API
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock data
      _members = ['User 1', 'User 2', 'User 3'];
      _isHost = true;
      
      // Initialize video player
      _controller = VideoPlayerController.networkUrl(
        Uri.parse('https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4'),
      );
      await _controller!.initialize();
      
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Room ${widget.roomId}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () => context.push('/chat/${widget.roomId}'),
          ),
          IconButton(
            icon: const Icon(Icons.people),
            onPressed: _showMembersList,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                if (_controller != null) ...[
                  AspectRatio(
                    aspectRatio: _controller!.value.aspectRatio,
                    child: VideoPlayer(_controller!),
                  ),
                  VideoProgressIndicator(_controller!, allowScrubbing: _isHost),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_isHost) ...[
                        IconButton(
                          icon: Icon(_controller!.value.isPlaying ? Icons.pause : Icons.play_arrow),
                          onPressed: () {
                            setState(() {
                              _controller!.value.isPlaying ? _controller!.pause() : _controller!.play();
                            });
                            // TODO: Sync with other users
                          },
                        ),
                      ],
                      Text('${_members.length} members'),
                    ],
                  ),
                ],
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Room Controls',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        if (_isHost) ...[
                          ElevatedButton.icon(
                            onPressed: () {
                              // TODO: Implement sync functionality
                            },
                            icon: const Icon(Icons.sync),
                            label: const Text('Sync Playback'),
                          ),
                          const SizedBox(height: 8),
                        ],
                        ElevatedButton.icon(
                          onPressed: () => context.push('/chat/${widget.roomId}'),
                          icon: const Icon(Icons.chat),
                          label: const Text('Open Chat'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  void _showMembersList() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Room Members',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ..._members.map((member) => ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(member),
              trailing: member == 'User 1' ? const Chip(label: Text('Host')) : null,
            )),
          ],
        ),
      ),
    );
  }
}
