import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:chorus/features/songs/presentation/pages/songs_list_page.dart';
import 'package:chorus/features/songs/presentation/pages/flashcard_page.dart';
import 'package:chorus/routing/routes.dart';

/// GoRouter Provider - 앱의 라우팅 설정을 관리
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.songs,
    debugLogDiagnostics: true, // 개발 중 라우팅 로그 확인
    routes: [
      GoRoute(
        path: AppRoutes.songs,
        name: AppRoutes.songsName,
        builder: (BuildContext context, GoRouterState state) {
          return const SongsListPage();
        },
      ),
      GoRoute(
        path: AppRoutes.flashcards,
        name: AppRoutes.flashcardsName,
        builder: (BuildContext context, GoRouterState state) {
          final extra = state.extra as Map<String, String>?;
          return FlashcardPage(
            songId: extra?['songId'] ?? '',
            songTitle: extra?['songTitle'] ?? 'Flashcards',
          );
        },
      ),
    ],

    // 에러 페이지 (404 등)
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('페이지를 찾을 수 없습니다: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.songs),
              child: const Text('홈으로 돌아가기'),
            ),
          ],
        ),
      ),
    ),
  );
});

/// GoRouter 확장 메서드들 - 타입 안전한 네비게이션
extension RouterExtension on BuildContext {
  /// 타입 안전하게 홈으로 이동
  void goToHome() => go(AppRoutes.home);

  // TODO: 설정 페이지와 프로필 페이지 구현 후 추가
  // void goToSettings() => go(AppRoutes.settings);
  // void goToProfile() => go(AppRoutes.profile);
}
