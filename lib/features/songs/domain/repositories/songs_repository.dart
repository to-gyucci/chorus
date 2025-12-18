import 'package:chorus/core/utils/typedef.dart';
import 'package:chorus/features/songs/domain/entities/song.dart';
import 'package:chorus/features/songs/domain/entities/flashcard.dart';

abstract class SongsRepository {
  FutureEither<List<Song>> getSongs();
  FutureEither<Song> getSongById(String id);
  FutureEither<List<Flashcard>> getFlashcardsBySongId(String songId);
  FutureEither<List<Flashcard>> getFlashcardsByDifficulty(String difficulty);
}
