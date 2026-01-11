// music_service.dart
import 'package:audioplayers/audioplayers.dart';

class MusicService {
  // Khởi tạo Singleton
  static final MusicService _instance = MusicService._internal();
  factory MusicService() => _instance;
  MusicService._internal();

  final AudioPlayer player = AudioPlayer();

// Bạn có thể chuyển các hàm play, pause, seek vào đây để dùng chung
}