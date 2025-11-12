import 'package:flutter/material.dart';

class AudioPlayerWidget extends StatefulWidget {
  final String audioUrl;

  const AudioPlayerWidget({
    super.key,
    required this.audioUrl,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  bool _isPlaying = false;
  double _currentPosition = 0.0;
  double _duration = 100.0; // Mock duration
  double _playbackSpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    // TODO: Initialize just_audio player
    // _audioPlayer = AudioPlayer();
    // await _audioPlayer.setUrl(widget.audioUrl);
    // _duration = _audioPlayer.duration?.inSeconds.toDouble() ?? 0.0;
  }

  @override
  void dispose() {
    // TODO: Dispose audio player
    // _audioPlayer.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    // TODO: Implement play/pause
    // if (_isPlaying) {
    //   _audioPlayer.play();
    // } else {
    //   _audioPlayer.pause();
    // }
  }

  void _seekTo(double position) {
    setState(() {
      _currentPosition = position;
    });
    // TODO: Implement seek
    // _audioPlayer.seek(Duration(seconds: position.toInt()));
  }

  void _changePlaybackSpeed() {
    setState(() {
      if (_playbackSpeed == 1.0) {
        _playbackSpeed = 1.25;
      } else if (_playbackSpeed == 1.25) {
        _playbackSpeed = 1.5;
      } else if (_playbackSpeed == 1.5) {
        _playbackSpeed = 2.0;
      } else {
        _playbackSpeed = 1.0;
      }
    });
    // TODO: Implement playback speed
    // _audioPlayer.setSpeed(_playbackSpeed);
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Album Art Placeholder
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.headphones,
            size: 80,
            color: Theme.of(context).primaryColor,
          ),
        ),
        const SizedBox(height: 32),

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
        const SizedBox(height: 24),

        // Playback Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Skip backward
            IconButton(
              icon: const Icon(Icons.replay_10),
              iconSize: 32,
              onPressed: () {
                _seekTo((_currentPosition - 10).clamp(0, _duration));
              },
            ),
            const SizedBox(width: 16),

            // Play/Pause
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                iconSize: 40,
                color: Colors.white,
                onPressed: _togglePlayPause,
              ),
            ),
            const SizedBox(width: 16),

            // Skip forward
            IconButton(
              icon: const Icon(Icons.forward_10),
              iconSize: 32,
              onPressed: () {
                _seekTo((_currentPosition + 10).clamp(0, _duration));
              },
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Playback Speed
        OutlinedButton(
          onPressed: _changePlaybackSpeed,
          child: Text('${_playbackSpeed}x'),
        ),
      ],
    );
  }
}
