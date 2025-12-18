import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:chorus/features/songs/domain/entities/song.dart';

part 'songs_state.freezed.dart';

@Freezed()
sealed class SongsState with _$SongsState {
  const factory SongsState.initial() = SongsStateInitial;
  const factory SongsState.loading() = SongsStateLoading;
  const factory SongsState.loaded(List<Song> songs) = SongsStateLoaded;
  const factory SongsState.error(String message) = SongsStateError;
}
