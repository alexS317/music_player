import 'dart:async';
import 'dart:io';

import 'package:external_path/external_path.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player/models/album.dart';
import 'package:music_player/providers/audio_query_provider.dart';
import 'package:music_player/services/user_settings.dart';
import 'package:device_audio_query/device_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';

final albumsProvider = AsyncNotifierProvider<AlbumsNotifier, List<Album>?>(
  AlbumsNotifier.new,
);

class AlbumsNotifier extends AsyncNotifier<List<Album>?> {
  DeviceAudioQuery get _audioQuery => ref.read(audioQueryProvider);
  final _userSettings = UserSettings();

  @override
  Future<List<Album>?> build() async {
    if (!await _hasAudioPermission()) return null;

    final baseFolder = await _getBaseFolder();
    if (baseFolder == null) return null;

    return _getAlbumsFromFolder(baseFolder);
  }

  Future<List<Album>> _getAlbumsFromFolder(Directory baseFolder) async {
    final subfolders = baseFolder.listSync().whereType<Directory>().where((
      folder,
    ) {
      final name = folder.path.split('/').last;
      return !name.startsWith('.');
    }).toList();

    final albums = <Album>[];
    for (final folder in subfolders) {
      final songs = await _loadSongsFromFolder(folder);
      albums.add(
        Album(
          title: folder.path.split('/').last,
          directory: folder,
          songs: songs,
        ),
      );
    }
    albums.sort((a, b) => a.title.compareTo(b.title));

    return albums;
  }

  Future<Directory?> _getBaseFolder() async {
    String? path = await _userSettings.getMusicFolderPath();
    if (path == null) {
      path = await ExternalPath.getExternalStoragePublicDirectory(
        ExternalPath.DIRECTORY_MUSIC,
      );
      await _userSettings.setMusicFolderPath(path);
    }

    final dir = Directory(path);
    return await dir.exists() ? dir : null;
  }

  Future<bool> _hasAudioPermission() async {
    if (await Permission.audio.isGranted) return true;
    final status = await Permission.audio.request();
    return status.isGranted;
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    if (!await _hasAudioPermission()) {
      state = const AsyncValue.data(null);
      return;
    }

    final baseFolder = await _getBaseFolder();
    if (baseFolder == null) {
      state = const AsyncValue.data(null);
      return;
    }

    final albums = await _getAlbumsFromFolder(baseFolder);
    state = AsyncValue.data(albums);
  }

  Future<Directory?> _pickFolder() async {
    final pickedPath = await FilePicker.platform.getDirectoryPath();
    return pickedPath != null ? Directory(pickedPath) : null;
  }

  Future<void> pickFolderAndReload() async {
    final pickedDir = await _pickFolder();
    if (pickedDir == null) return;

    await _userSettings.setMusicFolderPath(pickedDir.path);
    await refresh();
  }

  Future<List<SongModel>> _loadSongsFromFolder(Directory folder) async {
    return _audioQuery.querySongs(path: folder.path);
  }
}
