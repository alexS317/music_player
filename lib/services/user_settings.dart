import 'package:shared_preferences/shared_preferences.dart';

class UserSettings {
  final _musicFolderKey = 'music_folder_path';

  Future<String?> getMusicFolderPath() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_musicFolderKey);
  }

  Future<void> setMusicFolderPath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_musicFolderKey, path);
  }
}