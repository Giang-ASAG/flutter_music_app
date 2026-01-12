import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import 'dart:async';
import 'package:musicapp/Service/Background/audio_manager.dart';

class PlayingScreen extends StatefulWidget {
  const PlayingScreen({Key? key}) : super(key: key);

  @override
  State<PlayingScreen> createState() => _PlayingScreenState();
}

class _PlayingScreenState extends State<PlayingScreen> {
  // 1. QUẢN LÝ DANH SÁCH NHẠC
  int currentIndex = 0;
  final List<Map<String, String>> playlist = [
    {
      'url': 'https://thantrieu.com/resources/music/1121429554.mp3',
      'title': 'Feel Good Inc',
      'artist': 'Gorillaz',
      'image': 'https://thantrieu.com/resources/arts/1121429554.webp',
    },
    {
      'url': 'https://thantrieu.com/resources/music/1130295694.mp3',
      'title': 'SoundHelix Song 1',
      'artist': 'SoundHelix',
      'image': 'https://thantrieu.com/resources/arts/1130295694.webp',
    },
    {
      'url': 'https://thantrieu.com/resources/music/1130295695.mp3',
      'title': 'SoundHelix Song 2',
      'artist': 'SoundHelix',
      'image': 'https://thantrieu.com/resources/arts/1130295695.webp',
    },
    {
      'url': 'https://thantrieu.com/resources/music/1130295696.mp3',
      'title': 'SoundHelix Song 3',
      'artist': 'SoundHelix',
      'image': 'https://thantrieu.com/resources/arts/1130295696.webp',
    },
    {
      'url': 'https://thantrieu.com/resources/music/1130295697.mp3',
      'title': 'SoundHelix Song 8',
      'artist': 'SoundHelix',
      'image': 'https://thantrieu.com/resources/arts/1130295697.webp',
    },
  ];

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
    _initAudioService();
  }

  @override
  void dispose() {
    // Clean up callbacks
    AudioManager().onSkipToNext = null;
    AudioManager().onSkipToPrevious = null;

    _playbackSubscription?.cancel();
    _mediaItemSubscription?.cancel();
    super.dispose();
  }

  Future<void> _initAudioService() async {
    // ĐĂNG KÝ CALLBACKS trước khi load bài hát
    AudioManager().onSkipToNext = () {
      print('✅ UI received: Skip to Next');
      _nextSong();
    };

    AudioManager().onSkipToPrevious = () {
      print('✅ UI received: Skip to Previous');
      _previousSong();
    };

    await _loadCurrentSong();

    final audioHandler = AudioManager().handler;
    if (audioHandler != null) {
      _playbackSubscription = audioHandler.playbackState.listen((state) {
        if (mounted) {
          setState(() {
            isPlaying = state.playing;
            currentPosition = state.position;
            isAudioReady = state.processingState == AudioProcessingState.ready;
          });

          // TỰ ĐỘNG CHUYỂN BÀI KHI HẾT
          if (state.processingState == AudioProcessingState.completed) {
            isRepeat ? _loadCurrentSong() : _nextSong();
          }
        }
      });

      _mediaItemSubscription = audioHandler.mediaItem.listen((item) {
        if (mounted && item != null) {
          setState(() => totalDuration = item.duration ?? Duration.zero);
        }
      });
    }
  }

  Future<void> _loadCurrentSong() async {
    final song = playlist[currentIndex];
    try {
      await AudioManager().init(
        song['url']!,
        title: song['title']!,
        artist: song['artist']!,
        image: song['image']!,
      );
      if (isAudioReady) await AudioManager().play();
    } catch (e) {
      debugPrint("Error loading song: $e");
    }
  }

  void _nextSong() {
    setState(() {
      currentIndex = (currentIndex + 1) % playlist.length;
    });
    _loadCurrentSong();
  }

  void _previousSong() {
    setState(() {
      currentIndex = (currentIndex - 1 < 0)
          ? playlist.length - 1
          : currentIndex - 1;
    });
    _loadCurrentSong();
  }

  Future<void> _togglePlayPause() async {
    isPlaying ? await AudioManager().pause() : await AudioManager().play();
  }

  // 3. GIAO DIỆN (UI)
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final currentSong = playlist[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: size.height - MediaQuery.of(context).padding.vertical,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 10),
                  _buildTitle(),
                  SizedBox(height: size.height * 0.04),
                  _buildAlbumArt(size, currentSong['image']!),
                  SizedBox(height: size.height * 0.03),
                  _buildSongDetails(
                    currentSong['title']!,
                    currentSong['artist']!,
                  ),
                  const Spacer(),
                  _buildProgressBar(),
                  const SizedBox(height: 20),
                  _buildControls(),
                  const SizedBox(height: 20),
                  _buildBottomActions(),
                  const SizedBox(height: 20),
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
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          const Text(
            'Back',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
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
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Row(
            children: [
              Icon(Icons.notifications_outlined, color: Colors.white),
              const SizedBox(width: 15),
              Icon(Icons.settings_outlined, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumArt(Size size, String imageUrl) {
    return Container(
      width: size.width * 0.7,
      height: size.width * 0.7,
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
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.black,
            child: Icon(Icons.music_note, size: 100, color: Color(0xFFFF1744)),
          ),
        ),
      ),
    );
  }

  Widget _buildSongDetails(String title, String artist) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          artist,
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
              Text(
                _formatDuration(currentPosition),
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              IconButton(
                onPressed: () => setState(() => isFavorite = !isFavorite),
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? const Color(0xFFFF1744) : Colors.white70,
                ),
              ),
              Text(
                _formatDuration(totalDuration),
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
          Slider(
            value: progress.clamp(0.0, total > 0 ? total : 1.0),
            max: total > 0 ? total : 1.0,
            activeColor: const Color(0xFFFF1744),
            inactiveColor: Colors.white24,
            onChanged: isAudioReady
                ? (v) => AudioManager().seek(Duration(seconds: v.toInt()))
                : null,
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          icon: Icon(
            Icons.shuffle,
            color: isShuffle ? Color(0xFFFF1744) : Colors.white70,
          ),
          onPressed: () => setState(() => isShuffle = !isShuffle),
        ),
        IconButton(
          icon: const Icon(Icons.skip_previous, size: 45, color: Colors.white),
          onPressed: _previousSong,
        ),
        GestureDetector(
          onTap: isAudioReady ? _togglePlayPause : null,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
              color: Color(0xFFFF1744),
              shape: BoxShape.circle,
            ),
            child: !isAudioReady
                ? const CircularProgressIndicator(color: Colors.white)
                : Icon(
                    isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 45,
                    color: Colors.white,
                  ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.skip_next, size: 45, color: Colors.white),
          onPressed: _nextSong,
        ),
        IconButton(
          icon: Icon(
            Icons.repeat,
            color: isRepeat ? Color(0xFFFF1744) : Colors.white70,
          ),
          onPressed: () => setState(() => isRepeat = !isRepeat),
        ),
      ],
    );
  }

  Widget _buildBottomActions() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 50),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.share_outlined, color: Colors.white70),
          Icon(Icons.playlist_play, color: Colors.white70, size: 30),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return "${twoDigits(duration.inMinutes.remainder(60))}:${twoDigits(duration.inSeconds.remainder(60))}";
  }
}
