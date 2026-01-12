// lib/services/audio_handler.dart

import 'package:audioplayers/audioplayers.dart';
import 'package:audio_service/audio_service.dart';
import 'dart:async';

class MusicAudioHandler extends BaseAudioHandler with QueueHandler, SeekHandler {
  final AudioPlayer _player = AudioPlayer();

  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<PlayerState>? _stateSubscription;
  StreamSubscription<Duration?>? _durationSubscription;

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
                MediaAction.stop,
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
                MediaAction.stop,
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
    // Set media item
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

    // Set audio source
    await _player.setSourceUrl(url);

    // Get duration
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
    // Implement next song logic
    await _player.seek(Duration.zero);
    await _player.resume();
  }

  @override
  Future<void> skipToPrevious() async {
    // Implement previous song logic
    await _player.seek(Duration.zero);
  }

  @override
  Future<void> onTaskRemoved() async {
    // Stop when task is removed
    await stop();
  }

  Future<void> dispose() async {
    await _positionSubscription?.cancel();
    await _stateSubscription?.cancel();
    await _durationSubscription?.cancel();
    await _player.dispose();
  }
}