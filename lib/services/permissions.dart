import 'package:permission_handler/permission_handler.dart';

class Permissions {
  Future<bool> hasAudioPermission() async {
    if (await Permission.audio.isGranted) return true;

    final status = await Permission.audio.request();
    return status.isGranted;
  }
}
