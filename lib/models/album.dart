import 'dart:io';

import 'package:device_audio_query/device_audio_query.dart';

class Album {
  final String title;
  final Directory directory;
  final List<SongModel> songs;

  Album({
    required this.title,
    required this.directory,
    required this.songs,
  });
}
