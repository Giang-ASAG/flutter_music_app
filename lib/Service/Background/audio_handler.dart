import 'package:audio_service/audio_service.dart';
import 'package:audioplayers/audioplayers.dart';

class MyAudioHandler extends BaseAudioHandler with SeekHandler {
  final AudioPlayer _player = AudioPlayer();

  MyAudioHandler() {
    // Lắng nghe trạng thái từ Player để cập nhật thông báo hệ thống
    _player.onPlayerStateChanged.listen((state) {
      playbackState.add(playbackState.value.copyWith(
        controls: [
          MediaControl.skipToPrevious,
          state == PlayerState.playing ? MediaControl.pause : MediaControl.play,
          MediaControl.skipToNext,
        ],
        systemActions: const {MediaAction.seek},
        playing: state == PlayerState.playing,
        processingState: AudioProcessingState.ready,
      ));
    });

    // Cập nhật vị trí bài hát lên thông báo
    _player.onPositionChanged.listen((pos) {
      playbackState.add(playbackState.value.copyWith(updatePosition: pos));
    });
  }

  // --- ĐÂY LÀ HÀM BẠN ĐANG THIẾU ---
  Future<void> initAudio(String url, MediaItem item) async {
    mediaItem.add(item); // Đẩy thông tin bài hát (tên, ảnh) lên thông báo
    await _player.setSourceUrl(url);
    await _player.resume();
  }

  // Các hàm điều khiển bắt buộc từ BaseAudioHandler
  @override
  Future<void> play() => _player.resume();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);
}