import "package:flutter/material.dart";
import "package:youtube_player_flutter/youtube_player_flutter.dart";

class VideoScreen extends StatefulWidget {
  final String videoId;
  final String title;
  final String thumbnail;

  const VideoScreen({
    super.key,
    required this.videoId,
    required this.title,
    required this.thumbnail,
  });

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late YoutubePlayerController controller;

  @override
  void initState() {
    super.initState();

    controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        useHybridComposition: true,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Hero(
        tag: widget.videoId,
        child: YoutubePlayer(controller: controller),
      ),
    );
  }
}
