import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chorus/features/songs/domain/entities/song.dart';

part 'song_model.freezed.dart';
part 'song_model.g.dart';

@Freezed()
abstract class SongModel with _$SongModel {
  const SongModel._();

  const factory SongModel({
    required String id,
    required String title,
    required String artist,
    required String summary,
    required String lyrics,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SongModel;

  factory SongModel.fromJson(Map<String, dynamic> json) =>
      _$SongModelFromJson(json);

  Song toEntity() {
    return Song(
      id: id,
      title: title,
      artist: artist,
      summary: summary,
      lyrics: lyrics,
      createdAt: createdAt,
    );
  }
}
