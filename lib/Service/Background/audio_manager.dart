import 'package:audio_service/audio_service.dart';
import 'audio_handler.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  MusicAudioHandler? _audioHandler;

  String? currentUrl;
  String currentTitle = 'Feel Good Inc';
  String currentArtist = 'Gorillaz';
  String currentImage = 'https://images.unsplash.com/photo-1564769625905-50e93615e769?w=400';

  // CALLBACK để thông báo cho UI
  Function()? onSkipToNext;
  Function()? onSkipToPrevious;

  Future<void> init(
      String url, {
        String? title,
        String? artist,
        String? image,
      }) async {
    if (currentUrl == url) return;

    currentUrl = url;
    if (title != null) currentTitle = title;
    if (artist != null) currentArtist = artist;
    if (image != null) currentImage = image;

    _audioHandler ??= await AudioService.init(
      builder: () => MusicAudioHandler(),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.giang.musicapp',
        androidNotificationChannelName: 'Music Player',
        androidNotificationOngoing: false,
        androidStopForegroundOnPause: true,
        androidShowNotificationBadge: true,
      ),
    );

    // Set callbacks cho handler
    _audioHandler!.onNextCallback = onSkipToNext;
    _audioHandler!.onPreviousCallback = onSkipToPrevious;

    await _audioHandler!.loadMedia(
      url,
      title: currentTitle,
      artist: currentArtist,
      artUri: currentImage,
    );

    await _audioHandler!.play();
  }

  Future<void> play() async {
    await _audioHandler?.play();
  }

  Future<void> pause() async {
    await _audioHandler?.pause();
  }

  Future<void> seek(Duration position) async {
    await _audioHandler?.seek(position);
  }

  Future<void> stop() async {
    await _audioHandler?.stop();
  }

  MusicAudioHandler? get handler => _audioHandler;
}