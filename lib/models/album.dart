import 'dart:io';

import 'package:on_audio_query_pluse/on_audio_query.dart';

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
