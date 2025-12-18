import 'package:fpdart/fpdart.dart';
import 'package:chorus/core/errors/failures.dart';
import 'package:chorus/core/utils/typedef.dart';
import 'package:chorus/core/utils/logger.dart';
import 'package:chorus/features/songs/domain/entities/song.dart';
import 'package:chorus/features/songs/domain/entities/flashcard.dart';
import 'package:chorus/features/songs/domain/repositories/songs_repository.dart';
import 'package:chorus/features/songs/data/datasources/songs_remote_data_source.dart';

class SongsRepositoryImpl implements SongsRepository {
  final SongsRemoteDataSource remoteDataSource;

  SongsRepositoryImpl({required this.remoteDataSource});

  @override
  FutureEither<List<Song>> getSongs() async {
    try {
      final models = await remoteDataSource.getSongs();
      final songs = models.map((m) => m.toEntity()).toList();
      return right(songs);
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get songs', error: e, stackTrace: stackTrace);
      return left(Failure.server(message: e.toString()));
    }
  }

  @override
  FutureEither<Song> getSongById(String id) async {
    try {
      final model = await remoteDataSource.getSongById(id);
      return right(model.toEntity());
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get song by id',
          error: e, stackTrace: stackTrace);
      return left(Failure.server(message: e.toString()));
    }
  }

  @override
  FutureEither<List<Flashcard>> getFlashcardsBySongId(String songId) async {
    try {
      final models = await remoteDataSource.getFlashcardsBySongId(songId);
      final flashcards = models.map((m) => m.toEntity()).toList();
      return right(flashcards);
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get flashcards',
          error: e, stackTrace: stackTrace);
      return left(Failure.server(message: e.toString()));
    }
  }

  @override
  FutureEither<List<Flashcard>> getFlashcardsByDifficulty(
      String difficulty) async {
    try {
      final models =
          await remoteDataSource.getFlashcardsByDifficulty(difficulty);
      final flashcards = models.map((m) => m.toEntity()).toList();
      return right(flashcards);
    } catch (e, stackTrace) {
      AppLogger.error('Failed to get flashcards by difficulty',
          error: e, stackTrace: stackTrace);
      return left(Failure.server(message: e.toString()));
    }
  }
}
