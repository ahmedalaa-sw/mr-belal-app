import "package:flutter/material.dart";
import "package:cached_network_image/cached_network_image.dart";
import "package:shimmer/shimmer.dart";
import "package:youtube_player/videoscreen.dart";
import "ids.dart";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen"), centerTitle: true),
      body: ListView.builder(
        itemCount: ids.length,
        itemBuilder: (context, index) {
          final videoId = ids[index]["id"];
          final title = ids[index]["title"];
          final thumbnail = "https://img.youtube.com/vi/$videoId/0.jpg";

          return Padding(
            padding: const EdgeInsets.all(12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VideoScreen(
                      videoId: videoId,
                      title: title,
                      thumbnail: thumbnail,
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: videoId,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: thumbnail,
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,

                        /// Loading Animation
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(height: 200, color: Colors.white),
                        ),

                        /// لو حصل Error
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),

                        fadeInDuration: const Duration(milliseconds: 300),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
