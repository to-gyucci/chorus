import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chorus/core/errors/failures.dart';
import 'package:chorus/features/songs/data/datasources/songs_remote_data_source.dart';
import 'package:chorus/features/songs/data/repositories/songs_repository_impl.dart';
import 'package:chorus/features/songs/domain/repositories/songs_repository.dart';
import 'package:chorus/features/songs/presentation/providers/songs_state.dart';
import 'package:chorus/features/songs/presentation/providers/flashcards_state.dart';

part 'songs_provider.g.dart';

// ============ Helper ============

String _getFailureMessage(Failure failure) {
  return switch (failure) {
    ServerFailure(:final message) => message,
    NetworkFailure(:final message) => message,
    CacheFailure(:final message) => message,
    ValidationFailure(:final message) => message,
    UnexpectedFailure(:final message) => message,
  };
}

// ============ 의존성 Provider들 ============

@Riverpod(keepAlive: true)
SupabaseClient supabaseClient(Ref ref) {
  return Supabase.instance.client;
}

@Riverpod(keepAlive: true)
SongsRemoteDataSource songsRemoteDataSource(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return SongsRemoteDataSourceImpl(client);
}

@Riverpod(keepAlive: true)
SongsRepository songsRepository(Ref ref) {
  final remoteDataSource = ref.watch(songsRemoteDataSourceProvider);
  return SongsRepositoryImpl(remoteDataSource: remoteDataSource);
}

// ============ Songs State Notifier ============

@riverpod
class SongsNotifier extends _$SongsNotifier {
  @override
  SongsState build() {
    return const SongsState.initial();
  }

  Future<void> loadSongs() async {
    state = const SongsState.loading();

    final result = await ref.read(songsRepositoryProvider).getSongs();

    state = result.fold(
      (failure) => SongsState.error(_getFailureMessage(failure)),
      (songs) => SongsState.loaded(songs),
    );
  }
}

// ============ Flashcards State Notifier ============

@riverpod
class FlashcardsNotifier extends _$FlashcardsNotifier {
  @override
  FlashcardsState build() {
    return const FlashcardsState.initial();
  }

  Future<void> loadFlashcardsBySongId(String songId) async {
    state = const FlashcardsState.loading();

    final result =
        await ref.read(songsRepositoryProvider).getFlashcardsBySongId(songId);

    state = result.fold(
      (failure) => FlashcardsState.error(_getFailureMessage(failure)),
      (flashcards) => FlashcardsState.loaded(flashcards),
    );
  }

  Future<void> loadFlashcardsByDifficulty(String difficulty) async {
    state = const FlashcardsState.loading();

    final result = await ref
        .read(songsRepositoryProvider)
        .getFlashcardsByDifficulty(difficulty);

    state = result.fold(
      (failure) => FlashcardsState.error(_getFailureMessage(failure)),
      (flashcards) => FlashcardsState.loaded(flashcards),
    );
  }
}
