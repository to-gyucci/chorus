import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chorus/features/songs/data/models/song_model.dart';
import 'package:chorus/features/songs/data/models/flashcard_model.dart';

abstract class SongsRemoteDataSource {
  Future<List<SongModel>> getSongs();
  Future<SongModel> getSongById(String id);
  Future<List<FlashcardModel>> getFlashcardsBySongId(String songId);
  Future<List<FlashcardModel>> getFlashcardsByDifficulty(String difficulty);
}

class SongsRemoteDataSourceImpl implements SongsRemoteDataSource {
  final SupabaseClient client;

  SongsRemoteDataSourceImpl(this.client);

  @override
  Future<List<SongModel>> getSongs() async {
    final response = await client
        .from('songs')
        .select('id, title, artist, summary, lyrics, created_at')
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => SongModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<SongModel> getSongById(String id) async {
    final response = await client
        .from('songs')
        .select('id, title, artist, summary, lyrics, created_at')
        .eq('id', id)
        .single();

    return SongModel.fromJson(response);
  }

  @override
  Future<List<FlashcardModel>> getFlashcardsBySongId(String songId) async {
    final response = await client
        .from('flashcards')
        .select(
            'id, song_id, expression, meaning, example, context, difficulty, created_at')
        .eq('song_id', songId)
        .order('created_at', ascending: true);

    return (response as List)
        .map((json) => FlashcardModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<FlashcardModel>> getFlashcardsByDifficulty(
      String difficulty) async {
    final response = await client
        .from('flashcards')
        .select(
            'id, song_id, expression, meaning, example, context, difficulty, created_at')
        .eq('difficulty', difficulty)
        .order('created_at', ascending: true);

    return (response as List)
        .map((json) => FlashcardModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
