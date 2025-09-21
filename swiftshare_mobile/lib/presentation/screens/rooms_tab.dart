import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RoomsTab extends ConsumerStatefulWidget {
  const RoomsTab({super.key});

  @override
  ConsumerState<RoomsTab> createState() => _RoomsTabState();
}

class _RoomsTabState extends ConsumerState<RoomsTab> {
  final _joinCodeController = TextEditingController();
  bool _isLoading = false;
  List<Room> _rooms = [];

  @override
  void initState() {
    super.initState();
    _loadRooms();
  }

  @override
  void dispose() {
    _joinCodeController.dispose();
    super.dispose();
  }

  Future<void> _loadRooms() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // TODO: Load rooms from API
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock data
      _rooms = [
        Room(
          id: '1',
          title: 'Movie Night',
          code: 'ABC123',
          memberCount: 5,
          maxMembers: 10,
          isActive: true,
        ),
        Room(
          id: '2',
          title: 'Study Session',
          code: 'XYZ789',
          memberCount: 3,
          maxMembers: 8,
          isActive: false,
        ),
      ];
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading rooms: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _joinRoom() async {
    final code = _joinCodeController.text.trim();
    if (code.isEmpty) return;

    try {
      // TODO: Join room API call
      await Future.delayed(const Duration(seconds: 1));
      
      if (mounted) {
        context.push('/rooms/detail/joined-room');
        _joinCodeController.clear();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error joining room: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rooms'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/rooms/create'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadRooms,
        child: Column(
          children: [
            // Join room section
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Join a Room',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _joinCodeController,
                          decoration: const InputDecoration(
                            hintText: 'Enter room code',
                            border: OutlineInputBorder(),
                          ),
                          textCapitalization: TextCapitalization.characters,
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _joinRoom,
                        child: const Text('Join'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Rooms list
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _rooms.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.meeting_room, size: 64, color: Colors.grey),
                              SizedBox(height: 16),
                              Text('No rooms available'),
                              SizedBox(height: 8),
                              Text('Create a room or join one with a code'),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: _rooms.length,
                          itemBuilder: (context, index) {
                            final room = _rooms[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: room.isActive
                                      ? Colors.green
                                      : Colors.grey,
                                  child: const Icon(Icons.meeting_room, color: Colors.white),
                                ),
                                title: Text(room.title),
                                subtitle: Text(
                                  'Code: ${room.code} • ${room.memberCount}/${room.maxMembers} members',
                                ),
                                trailing: room.isActive
                                    ? const Icon(Icons.play_circle, color: Colors.green)
                                    : const Icon(Icons.pause_circle, color: Colors.grey),
                                onTap: () => context.push('/rooms/detail/${room.id}'),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/rooms/create'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class Room {
  final String id;
  final String title;
  final String code;
  final int memberCount;
  final int maxMembers;
  final bool isActive;

  Room({
    required this.id,
    required this.title,
    required this.code,
    required this.memberCount,
    required this.maxMembers,
    required this.isActive,
  });
}
