import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:audio_service/audio_service.dart';
import 'dart:async';

// ============================================
// 1. AUDIO HANDLER - Quản lý background audio
// ============================================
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
      playbackState.add(playbackState.value.copyWith(
        updatePosition: position,
      ));
    });

    // Listen to state changes
    _stateSubscription = _player.onPlayerStateChanged.listen((state) {
      switch (state) {
        case PlayerState.playing:
          playbackState.add(playbackState.value.copyWith(
            playing: true,
            processingState: AudioProcessingState.ready,
            controls: [
              MediaControl.skipToPrevious,
              MediaControl.pause,
              MediaControl.skipToNext,
              MediaControl.stop,
            ],
          ));
          break;
        case PlayerState.paused:
          playbackState.add(playbackState.value.copyWith(
            playing: false,
            processingState: AudioProcessingState.ready,
            controls: [
              MediaControl.skipToPrevious,
              MediaControl.play,
              MediaControl.skipToNext,
              MediaControl.stop,
            ],
          ));
          break;
        case PlayerState.completed:
          playbackState.add(playbackState.value.copyWith(
            playing: false,
            processingState: AudioProcessingState.completed,
          ));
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

  Future<void> loadMedia(String url, {
    required String title,
    required String artist,
    String? artUri,
  }) async {
    // Set media item
    mediaItem.add(MediaItem(
      id: url,
      album: 'Album',
      title: title,
      artist: artist,
      artUri: artUri != null ? Uri.parse(artUri) : null,
      duration: Duration.zero,
    ));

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

// ============================================
// 2. AUDIO MANAGER SINGLETON
// ============================================
class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  MusicAudioHandler? _audioHandler;

  String? currentUrl;
  String currentTitle = 'Feel Good Inc';
  String currentArtist = 'Gorillaz';
  String currentImage = 'https://images.unsplash.com/photo-1564769625905-50e93615e769?w=400';

  Future<void> init(String url, {
    String? title,
    String? artist,
    String? image,
  }) async {
    if (currentUrl == url) return;

    currentUrl = url;
    if (title != null) currentTitle = title;
    if (artist != null) currentArtist = artist;
    if (image != null) currentImage = image;

    // Initialize audio handler if not already done
    _audioHandler ??= await AudioService.init(
      builder: () => MusicAudioHandler(),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.giang.musicapp',
        androidNotificationChannelName: 'Music Player',
        androidNotificationOngoing: true,
        androidStopForegroundOnPause: true,
        androidShowNotificationBadge: true,
      ),
    );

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

// ============================================
// 3. PLAYING SCREEN (Updated)
// ============================================
class PlayingScreen extends StatefulWidget {
  const PlayingScreen({Key? key}) : super(key: key);

  @override
  State<PlayingScreen> createState() => _PlayingScreenState();
}

class _PlayingScreenState extends State<PlayingScreen> {
  MusicAudioHandler? _audioHandler;

  bool isPlaying = false;
  bool isShuffle = false;
  bool isRepeat = false;
  bool isFavorite = false;
  Duration currentPosition = Duration.zero;
  Duration totalDuration = Duration.zero;
  bool isAudioReady = false;

  StreamSubscription<PlaybackState>? _playbackSubscription;
  StreamSubscription<MediaItem?>? _mediaItemSubscription;

  @override
  void initState() {
    super.initState();
    _loadMusic();
  }

  @override
  void dispose() {
    _playbackSubscription?.cancel();
    _mediaItemSubscription?.cancel();
    super.dispose();
  }

  Future<void> _loadMusic() async {
    try {
      print('Starting to load music...');

      await AudioManager().init(
        'https://thantrieu.com/resources/music/1121429554.mp3',
        title: 'Feel Good Inc',
        artist: 'Gorillaz',
        image: 'https://images.unsplash.com/photo-1564769625905-50e93615e769?w=400',
      );

      print('AudioManager initialized');

      _audioHandler = AudioManager().handler;

      if (_audioHandler != null) {
        print('AudioHandler is ready');

        // Listen to playback state
        _playbackSubscription = _audioHandler!.playbackState.listen((state) {
          if (mounted) {
            setState(() {
              isPlaying = state.playing;
              currentPosition = state.position;
              isAudioReady = state.processingState == AudioProcessingState.ready;
            });
          }
        });

        // Listen to media item
        _mediaItemSubscription = _audioHandler!.mediaItem.listen((item) {
          if (mounted && item != null) {
            setState(() {
              totalDuration = item.duration ?? Duration.zero;
            });
          }
        });
      } else {
        print('ERROR: AudioHandler is null!');
      }
    } catch (e, stackTrace) {
      print('Error loading music: $e');
      print('Stack trace: $stackTrace');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Không thể tải bài hát: $e'),
            backgroundColor: Colors.redAccent,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  Future<void> _togglePlayPause() async {
    if (isPlaying) {
      await AudioManager().pause();
    } else {
      await AudioManager().play();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  _buildHeader(),
                  SizedBox(height: size.height * 0.01),
                  _buildTitle(),
                  SizedBox(height: size.height * 0.04),
                  _buildAlbumArt(size),
                  SizedBox(height: size.height * 0.03),
                  _buildSongDetails(),
                  const Spacer(),
                  _buildProgressBar(),
                  SizedBox(height: size.height * 0.02),
                  _buildControls(),
                  SizedBox(height: size.height * 0.02),
                  _buildBottomActions(),
                  SizedBox(height: size.height * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 30),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 10),
          const Text('Back', style: TextStyle(color: Colors.white, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Now Playing',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_outlined),
                color: Colors.white,
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.settings_outlined),
                color: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumArt(Size size) {
    final artSize = size.width * 0.7;
    return Container(
      width: artSize,
      height: artSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF1744).withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          AudioManager().currentImage,
          fit: BoxFit.cover,
          errorBuilder: (context, e, s) => Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.music_note, size: 100, color: Color(0xFFFF1744)),
          ),
        ),
      ),
    );
  }

  Widget _buildSongDetails() {
    return Column(
      children: [
        Text(
          AudioManager().currentArtist,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          AudioManager().currentTitle,
          style: const TextStyle(fontSize: 16, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    double progress = currentPosition.inSeconds.toDouble();
    double total = totalDuration.inSeconds.toDouble();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_formatDuration(currentPosition), style: const TextStyle(color: Colors.white70, fontSize: 12)),
              IconButton(
                onPressed: () => setState(() => isFavorite = !isFavorite),
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? const Color(0xFFFF1744) : Colors.white70),
              ),
              Text(_formatDuration(totalDuration), style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          SliderTheme(
            data: const SliderThemeData(
              trackHeight: 3,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: progress.clamp(0.0, total > 0 ? total : 1.0),
              min: 0,
              max: total > 0 ? total : 1.0,
              activeColor: const Color(0xFFFF1744),
              inactiveColor: Colors.white24,
              onChanged: isAudioReady ? (v) => AudioManager().seek(Duration(seconds: v.toInt())) : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: () => setState(() => isShuffle = !isShuffle),
            icon: const Icon(Icons.shuffle),
            color: isShuffle ? const Color(0xFFFF1744) : Colors.white70,
            iconSize: 24,
          ),
          IconButton(
            onPressed: () async {
              await AudioManager().seek(Duration.zero);
            },
            icon: const Icon(Icons.skip_previous),
            color: Colors.white,
            iconSize: 36,
          ),
          GestureDetector(
            onTap: isAudioReady ? _togglePlayPause : null,
            child: Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(color: Color(0xFFFF1744), shape: BoxShape.circle),
              child: !isAudioReady
                  ? const Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                  : Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 36),
            ),
          ),
          IconButton(
            onPressed: () async {
              await AudioManager().seek(Duration.zero);
            },
            icon: const Icon(Icons.skip_next),
            color: Colors.white,
            iconSize: 36,
          ),
          IconButton(
            onPressed: () => setState(() => isRepeat = !isRepeat),
            icon: const Icon(Icons.repeat),
            color: isRepeat ? const Color(0xFFFF1744) : Colors.white70,
            iconSize: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.share_outlined, color: Colors.white70, size: 24),
          Icon(Icons.playlist_play, color: Colors.white70, size: 28),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
  }
}