import 'package:device_audio_query/device_audio_query.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final audioQueryProvider = Provider<DeviceAudioQuery>(
  (ref) => DeviceAudioQuery(),
);
