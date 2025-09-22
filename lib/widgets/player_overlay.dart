import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player/providers/audio_provider.dart';

class PlayerOverlay extends ConsumerWidget {
  const PlayerOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioController = ref.watch(audioControllerProvider);

    // if (audioController.player.sequenceState.sequence.isEmpty) {
    //   return SizedBox.shrink();
    // }

    return Align(
      alignment: AlignmentGeometry.bottomCenter,
      child: Container(
        margin: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                leading: Icon(Icons.music_note_rounded, size: 30),
                title: StreamBuilder(
                  stream: audioController.player.sequenceStateStream,
                  builder: (context, snapshot) {
                    final currentSong = snapshot.data?.currentSource;
                    String title = '';
                    if (currentSong?.tag is Map) {
                      title = (currentSong?.tag as Map)['title'] ?? '';
                    }
                    return Text(title, overflow: TextOverflow.ellipsis);
                  },
                ),
                trailing: IconButton(
                  onPressed: () => audioController.handlePlayPause(),
                  icon: StreamBuilder(
                    stream: audioController.player.playingStream,
                    builder: (context, snapshot) {
                      final playing = audioController.player.playing;
                      return Icon(
                        playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 30,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
