import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player/models/album.dart';
import 'package:music_player/providers/audio_provider.dart';
import 'package:on_audio_query_pluse/on_audio_query.dart';

class AlbumScreen extends ConsumerWidget {
  const AlbumScreen({super.key, required this.album});
  final Album album;

  String formatSongTime(int? duration) {
    final songDuration = Duration(milliseconds: duration ?? 0);
    return songDuration.toString().substring(2, 7);
  }

  void playShuffle(AudioController controller, List<SongModel> songs) async {
    await controller.loadPlaylist(songs, shuffled: true);
    await controller.playShuffled();
  }

  void playSong(
    AudioController controller,
    List<SongModel> songs,
    int currentIndex,
  ) async {
    await controller.loadPlaylist(songs, index: currentIndex);
    await controller.playLinear();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioController = ref.watch(audioControllerProvider);
    final songs = album.songs;

    return Scaffold(
      appBar: AppBar(title: Text(album.title)),
      body: songs.isEmpty
          ? const Center(child: Text('No songs found.'))
          : Column(
              spacing: 4.0,
              children: [
                SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () => playShuffle(audioController, songs),
                  icon: const Icon(Icons.shuffle_rounded, size: 20),
                  label: Text('Shuffle', style: TextStyle(fontSize: 16.0)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
                Text('${songs.length} Songs', style: TextStyle(fontSize: 16.0)),
                Expanded(
                  child: ListView.builder(
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      final song = songs[index];
                      final currentIndex = songs.indexOf(song);

                      return ListTile(
                        onTap: () =>
                            playSong(audioController, songs, currentIndex),
                        title: Text(
                          song.displayNameWOExt,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          '${formatSongTime(song.duration)} | ${song.artist ?? 'Unknown Artist'}',
                          overflow: TextOverflow.ellipsis,
                        ),
                        leading: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(
                                '${currentIndex < 10 ? '0' : ''}${currentIndex + 1}',
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(6.0),
                                ),
                                color: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                              ),
                              child: const Icon(Icons.music_note_rounded),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
