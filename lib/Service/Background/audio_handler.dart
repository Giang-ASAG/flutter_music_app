import 'package:audioplayers/audioplayers.dart';
import 'package:audio_service/audio_service.dart';
import 'dart:async';

class MusicAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final AudioPlayer _player = AudioPlayer();

  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _stateSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

  // Callbacks để thông báo cho UI
  Function()? onNextCallback;
  Function()? onPreviousCallback;

  MusicAudioHandler() {
    _init();
  }

  void _init() {
    // Listen to position changes
    _positionSubscription = _player.onPositionChanged.listen((position) {
      playbackState.add(playbackState.value.copyWith(updatePosition: position));
    });

    // Listen to state changes
    _stateSubscription = _player.onPlayerStateChanged.listen((state) {
      switch (state) {
        case PlayerState.playing:
          playbackState.add(
            playbackState.value.copyWith(
              playing: true,
              processingState: AudioProcessingState.ready,
              controls: [
                MediaControl.skipToPrevious,
                MediaControl.pause,
                MediaControl.skipToNext,
                MediaControl.stop,
              ],
              systemActions: const {
                MediaAction.seek,
                MediaAction.skipToPrevious,
                MediaAction.skipToNext,
              },
            ),
          );
          break;
        case PlayerState.paused:
          playbackState.add(
            playbackState.value.copyWith(
              playing: false,
              processingState: AudioProcessingState.ready,
              controls: [
                MediaControl.skipToPrevious,
                MediaControl.play,
                MediaControl.skipToNext,
                MediaControl.stop,
              ],
              systemActions: const {
                MediaAction.seek,
                MediaAction.skipToPrevious,
                MediaAction.skipToNext,
              },
            ),
          );
          break;
        case PlayerState.completed:
          playbackState.add(
            playbackState.value.copyWith(
              playing: false,
              processingState: AudioProcessingState.completed,
            ),
          );
          break;
        default:
          break;
      }
    });

    // Listen to duration changes
    _durationSubscription = _player.onDurationChanged.listen((duration) {
      if (duration != null) {
        mediaItem.add(mediaItem.value?.copyWith(duration: duration));
      }
    });
  }

  Future<void> loadMedia(
      String url, {
        required String title,
        required String artist,
        String? artUri,
      }) async {
    mediaItem.add(
      MediaItem(
        id: url,
        album: 'Album',
        title: title,
        artist: artist,
        artUri: artUri != null ? Uri.parse(artUri) : null,
        duration: Duration.zero,
      ),
    );

    await _player.setSourceUrl(url);

    final duration = await _player.getDuration();
    if (duration != null) {
      mediaItem.add(mediaItem.value?.copyWith(duration: duration));
    }
  }

  @override
  Future<void> play() async {
    await _player.resume();
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    await _player.stop();
    await super.stop();
  }

  @override
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }

  @override
  Future<void> skipToNext() async {
    print('🎵 Notification: Skip to Next clicked');
    // Gọi callback để thông báo cho UI
    onNextCallback?.call();
  }

  @override
  Future<void> skipToPrevious() async {
    print('🎵 Notification: Skip to Previous clicked');
    // Gọi callback để thông báo cho UI
    onPreviousCallback?.call();
  }

  @override
  Future<void> onTaskRemoved() async {
    await stop();
  }

  Future<void> dispose() async {
    await _positionSubscription?.cancel();
    await _stateSubscription?.cancel();
    await _durationSubscription?.cancel();
    await _player.dispose();
  }
}