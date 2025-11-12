import 'package:flutter/material.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  bool _isPlaying = false;
  bool _showControls = true;
  double _currentPosition = 0.0;
  double _duration = 100.0; // Mock duration

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    // TODO: Initialize video_player
    // _videoController = VideoPlayerController.network(widget.videoUrl);
    // await _videoController.initialize();
    // _duration = _videoController.value.duration.inSeconds.toDouble();
    // setState(() {});
  }

  @override
  void dispose() {
    // TODO: Dispose video player
    // _videoController.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    // TODO: Implement play/pause
    // if (_isPlaying) {
    //   _videoController.play();
    // } else {
    //   _videoController.pause();
    // }
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  void _seekTo(double position) {
    setState(() {
      _currentPosition = position;
    });
    // TODO: Implement seek
    // _videoController.seekTo(Duration(seconds: position.toInt()));
  }

  String _formatDuration(double seconds) {
    final duration = Duration(seconds: seconds.toInt());
    final minutes = duration.inMinutes;
    final remainingSeconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Video Player Area
        AspectRatio(
          aspectRatio: 16 / 9,
          child: GestureDetector(
            onTap: _toggleControls,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Video placeholder
                Container(
                  color: Colors.black,
                  child: const Center(
                    child: Icon(
                      Icons.video_library,
                      size: 80,
                      color: Colors.white54,
                    ),
                  ),
                ),

                // TODO: Replace with actual video player
                // VideoPlayer(_videoController),

                // Play button overlay
                if (_showControls)
                  Container(
                    color: Colors.black.withOpacity(0.3),
                    child: Center(
                      child: IconButton(
                        icon: Icon(
                          _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                          size: 64,
                          color: Colors.white,
                        ),
                        onPressed: _togglePlayPause,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Progress Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Slider(
                value: _currentPosition,
                max: _duration,
                onChanged: _seekTo,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_formatDuration(_currentPosition)),
                    Text(_formatDuration(_duration)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Video Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.replay_10),
              onPressed: () {
                _seekTo((_currentPosition - 10).clamp(0, _duration));
              },
            ),
            const SizedBox(width: 16),
            ElevatedButton.icon(
              onPressed: _togglePlayPause,
              icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
              label: Text(_isPlaying ? 'Pause' : 'Play'),
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: const Icon(Icons.forward_10),
              onPressed: () {
                _seekTo((_currentPosition + 10).clamp(0, _duration));
              },
            ),
          ],
        ),
      ],
    );
  }
}
