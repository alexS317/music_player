import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:on_audio_query_pluse/on_audio_query.dart';

final audioControllerProvider = Provider<AudioController>((ref) {
  final controller = AudioController();
  ref.onDispose(() => controller.dispose());
  return controller;
});

class AudioController {
  final player = AudioPlayer();

  void dispose() {
    player.dispose();
  }

  Future<void> loadPlaylist(
    List<SongModel> songs, {
    bool shuffled = false,
    int index = 0,
  }) async {
    final playList = songs
        .map(
          (song) => AudioSource.file(
            song.data,
            tag: MediaItem(
              id: song.id.toString(),
              title: song.displayNameWOExt,
              artist: song.artist,
              album: song.album,
              duration: Duration(milliseconds: song.duration ?? 0),
            ),
          ),
        )
        .toList();
    await player.setAudioSources(
      playList,
      initialIndex: shuffled ? Random().nextInt(playList.length) : index,
      initialPosition: Duration.zero,
      preload: true,
    );
  }

  Future<void> playLinear() async {
    await player.setShuffleModeEnabled(false);
    await player.play();
  }

  Future<void> playShuffled() async {
    await player.setShuffleModeEnabled(true);
    await player.shuffle();
    await player.play();
  }

  Future<void> handlePlayPause() async {
    if (player.playing) {
      await player.pause();
    } else {
      await player.play();
    }
  }

  Future<void> switchLoopMode() async {
    switch (player.loopMode) {
      case LoopMode.off:
        await player.setLoopMode(LoopMode.all);
        break;
      case LoopMode.all:
        await player.setLoopMode(LoopMode.one);
        break;
      case LoopMode.one:
        await player.setLoopMode(LoopMode.off);
        break;
    }
  }

  Future<void> switchShuffleMode() async {
    switch (player.shuffleModeEnabled) {
      case true:
        await player.setShuffleModeEnabled(false);
        break;
      case false:
        await player.setShuffleModeEnabled(true);
        break;
    }
  }
}
