import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:chorus/features/songs/domain/entities/song.dart';
import 'package:chorus/features/songs/presentation/providers/songs_provider.dart';
import 'package:chorus/features/songs/presentation/providers/songs_state.dart';
import 'package:chorus/routing/routes.dart';

class SongsListPage extends ConsumerStatefulWidget {
  const SongsListPage({super.key});

  @override
  ConsumerState<SongsListPage> createState() => _SongsListPageState();
}

class _SongsListPageState extends ConsumerState<SongsListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(songsProvider.notifier).loadSongs();
    });
  }

  @override
  Widget build(BuildContext context) {
    final songsState = ref.watch(songsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Songs'),
      ),
      body: _buildBody(songsState),
    );
  }

  Widget _buildBody(SongsState state) {
    return switch (state) {
      SongsStateInitial() => const Center(child: Text('Loading songs...')),
      SongsStateLoading() => const Center(child: CircularProgressIndicator()),
      SongsStateLoaded(:final songs) => _buildSongsList(songs),
      SongsStateError(:final message) => _buildError(message),
    };
  }

  Widget _buildSongsList(List<Song> songs) {
    if (songs.isEmpty) {
      return const Center(child: Text('No songs found'));
    }
    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        final song = songs[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.music_note),
            ),
            title: Text(
              song.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(song.artist),
                const SizedBox(height: 4),
                Text(
                  song.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.push(
                AppRoutes.flashcards,
                extra: {'songId': song.id, 'songTitle': song.title},
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref.read(songsProvider.notifier).loadSongs();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
