import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:music_player/providers/audio_provider.dart';
import 'package:device_audio_query/device_audio_query.dart';
import 'package:music_player/providers/audio_query_provider.dart';

class PlayerOverlay extends ConsumerStatefulWidget {
  const PlayerOverlay({super.key});

  @override
  ConsumerState<PlayerOverlay> createState() {
    return _PlayerOverlay();
  }
}

class _PlayerOverlay extends ConsumerState<PlayerOverlay> {
  bool isFullScreen = false;
  IndexedAudioSource? currentSong;

  void switchScreenView() async {
    await Future.delayed(Duration(milliseconds: 180));
    setState(() => isFullScreen = !isFullScreen);
  }

  @override
  Widget build(BuildContext context) {
    final audioQuery = ref.watch(audioQueryProvider);
    final audioController = ref.watch(audioControllerProvider);
    final sequenceStateStream = audioController.player.sequenceStateStream;

    IconButton switchPlayPauseButton() {
      return IconButton(
        onPressed: () => audioController.handlePlayPause(),
        icon: Icon(
          audioController.player.playing
              ? Icons.pause_rounded
              : Icons.play_arrow_rounded,
        ),
      );
    }

    Icon switchLoopIcon() {
      switch (audioController.player.loopMode) {
        case LoopMode.off:
          return Icon(Icons.repeat_rounded);
        case LoopMode.all:
          return Icon(Icons.repeat_on_rounded);
        case LoopMode.one:
          return Icon(Icons.repeat_one_on_rounded);
      }
    }

    Widget selectCoverArtwork() {
      final int id = int.parse((currentSong?.tag as MediaItem).id);
      final double size = MediaQuery.sizeOf(context).width * 0.8;

      return FutureBuilder(
        future: audioQuery.queryArtwork(
          id: id,
          type: ArtworkType.audio,
          size: 1000,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.memory(
                snapshot.data!,
                width: size,
                height: size,
                fit: BoxFit.cover,
              ),
            );
          }
          return Icon(
            Icons.music_note_rounded,
            size: MediaQuery.sizeOf(context).width * 0.8,
          );
        },
      );
    }

    final currentMetadata = StreamBuilder<SequenceState>(
      stream: sequenceStateStream,
      builder: (context, snapshot) {
        currentSong = snapshot.data?.currentSource;
        final tag = currentSong?.tag;
        String title = '';
        String album = 'Unknown Album';
        String artist = 'Unknown Artist';

        if (tag is MediaItem) {
          title = tag.title;
          album = tag.album ?? 'Unknown Album';
          artist = tag.artist ?? 'Unknown Artist';
        }

        if (isFullScreen) {
          return Padding(
            padding: const EdgeInsets.all(6.0),
            child: Column(
              spacing: 6.0,
              children: [
                Text(
                  album,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16.0),
                ),
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
                ),
                Text(artist, overflow: TextOverflow.ellipsis),
              ],
            ),
          );
        }

        return Text(title, overflow: TextOverflow.ellipsis);
      },
    );

    return StreamBuilder<SequenceState>(
      stream: sequenceStateStream,
      builder: (context, snapshot) {
        final sequence = snapshot.data?.sequence ?? [];

        if (sequence.isEmpty) {
          return SizedBox.shrink();
        }

        return Align(
          alignment: AlignmentGeometry.bottomCenter,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            margin: EdgeInsets.all(isFullScreen ? 0 : 8.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(isFullScreen ? 0 : 12.0),
            ),
            height: isFullScreen ? MediaQuery.of(context).size.height : 60,
            child: Material(
              type: MaterialType.transparency,
              child: isFullScreen
                  ? Column(
                      key: ValueKey('full'),
                      spacing: 12.0,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: switchScreenView,
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                              ),
                            ),
                          ],
                        ),
                        selectCoverArtwork(),
                        currentMetadata,
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 4.0,
                          ),
                          child: StreamBuilder<Duration>(
                            stream: audioController.player.positionStream,
                            builder: (context, snapshot) {
                              final position = snapshot.data ?? Duration.zero;
                              Duration duration = Duration.zero;

                              if (currentSong?.tag is MediaItem) {
                                duration = currentSong?.tag.duration;
                              }

                              return ProgressBar(
                                progress: position,
                                total: duration,
                                onSeek: (dur) =>
                                    audioController.player.seek(dur),
                                progressBarColor: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                                thumbColor: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                              );
                            },
                          ),
                        ),
                        Row(
                          spacing: 8.0,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () =>
                                  audioController.switchShuffleMode(),
                              icon: Icon(
                                audioController.player.shuffleModeEnabled
                                    ? Icons.shuffle_on_rounded
                                    : Icons.shuffle_rounded,
                              ),
                            ),
                            IconButton(
                              onPressed: () =>
                                  audioController.player.seekToPrevious(),
                              icon: const Icon(Icons.skip_previous_rounded),
                            ),
                            switchPlayPauseButton(),
                            IconButton(
                              onPressed: () =>
                                  audioController.player.seekToNext(),
                              icon: const Icon(Icons.skip_next_rounded),
                            ),
                            IconButton(
                              onPressed: () => audioController.switchLoopMode(),
                              icon: switchLoopIcon(),
                            ),
                          ],
                        ),
                      ],
                    )
                  : ListTile(
                      key: ValueKey('mini'),
                      onTap: switchScreenView,
                      leading: const Icon(Icons.music_note_rounded),
                      title: currentMetadata,
                      trailing: switchPlayPauseButton(),
                    ),
            ),
          ),
        );
      },
    );
  }
}
