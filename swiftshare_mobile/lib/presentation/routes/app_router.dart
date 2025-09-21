import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../screens/splash_screen.dart';
import '../screens/main_screen.dart';
import '../screens/video_detail_screen.dart';
import '../screens/create_video_screen.dart';
import '../screens/room_detail_screen.dart';
import '../screens/create_room_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/settings_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainScreen(child: child),
        routes: [
          GoRoute(
            path: '/videos',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: '/detail/:id',
                builder: (context, state) => VideoDetailScreen(
                  videoId: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: '/create',
                builder: (context, state) => const CreateVideoScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/rooms',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: '/detail/:id',
                builder: (context, state) => RoomDetailScreen(
                  roomId: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: '/create',
                builder: (context, state) => const CreateRoomScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/chat',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: '/:roomId',
                builder: (context, state) => ChatScreen(
                  roomId: state.pathParameters['roomId']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});

// Navigation helpers
extension AppRouterExtension on GoRouter {
  void goToVideos() => go('/videos');
  void goToVideoDetail(String id) => go('/videos/detail/$id');
  void goToCreateVideo() => go('/videos/create');
  void goToRooms() => go('/rooms');
  void goToRoomDetail(String id) => go('/rooms/detail/$id');
  void goToCreateRoom() => go('/rooms/create');
  void goToChat(String roomId) => go('/chat/$roomId');
  void goToSettings() => go('/settings');
}