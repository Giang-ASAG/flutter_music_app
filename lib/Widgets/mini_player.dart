import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';
import 'package:musicapp/Service/Background/audio_manager.dart';

class MiniPlayer extends StatelessWidget {
  final VoidCallback? onTap;

  const MiniPlayer({Key? key, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final audioHandler = AudioManager().handler;

    if (audioHandler == null) return const SizedBox.shrink();

    return StreamBuilder<PlaybackState>(
      stream: audioHandler.playbackState,
      // THÊM DÒNG NÀY: Lấy trạng thái hiện tại ngay lập tức khi quay về
      initialData: audioHandler.playbackState.value,
      builder: (context, snapshot) {
        final playbackState = snapshot.data;
        final processingState =
            playbackState?.processingState ?? AudioProcessingState.idle;

        if (processingState == AudioProcessingState.idle) {
          return const SizedBox.shrink();
        }

        return StreamBuilder<MediaItem?>(
          stream: audioHandler.mediaItem,
          // THÊM DÒNG NÀY: Lấy thông tin bài hát hiện tại ngay lập tức
          initialData: audioHandler.mediaItem.value,
          builder: (context, mediaSnapshot) {
            final mediaItem = mediaSnapshot.data;
            if (mediaItem == null) return const SizedBox.shrink();

            return GestureDetector(
              onTap: onTap,
              child: _buildPlayerUI(context, playbackState!, mediaItem),
            );
          },
        );
      },
    );
  }

  Widget _buildPlayerUI(
    BuildContext context,
    PlaybackState playbackState,
    MediaItem mediaItem,
  ) {
    final isPlaying = playbackState.playing;

    // Tính toán tiến trình nhạc
    return StreamBuilder<Duration>(
      stream: AudioService.position,
      builder: (context, positionSnapshot) {
        final position = positionSnapshot.data ?? Duration.zero;
        final total = mediaItem.duration ?? Duration.zero;
        final progress = total.inSeconds > 0
            ? position.inSeconds / total.inSeconds
            : 0.0;

        return Container(
          margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF1744).withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Ảnh bìa
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        mediaItem.artUri?.toString() ?? '',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, _, __) => Container(
                          width: 50,
                          height: 50,
                          color: Colors.grey[800],
                          child: const Icon(
                            Icons.music_note,
                            color: Color(0xFFFF1744),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Thông tin bài hát
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            mediaItem.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            mediaItem.artist ?? "Unknown",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    // Nút Play/Pause
                    IconButton(
                      icon: Icon(
                        isPlaying
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_filled,
                      ),
                      iconSize: 40,
                      color: const Color(0xFFFF1744),
                      onPressed: () => isPlaying
                          ? AudioManager().pause()
                          : AudioManager().play(),
                    ),
                    // Nút Đóng
                    IconButton(
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white70,
                        size: 20,
                      ),
                      onPressed: () => AudioManager().stop(),
                    ),
                  ],
                ),
              ),
              // Thanh tiến trình
              LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: Colors.white12,
                valueColor: const AlwaysStoppedAnimation(Color(0xFFFF1744)),
                minHeight: 2,
              ),
            ],
          ),
        );
      },
    );
  }
}
