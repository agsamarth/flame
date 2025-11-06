import 'package:flutter/material.dart';

class LessonsPage extends StatelessWidget {
  const LessonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CategorySection(
            title: 'Sustainable Farming',
            videos: [
              _VideoCard(
                title: 'Modern Parali Management',
                duration: '12:45',
                thumbnail: 'https://example.com/thumbnail1.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
              _VideoCard(
                title: 'Soil Health & Parali',
                duration: '08:30',
                thumbnail: 'https://example.com/thumbnail2.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _CategorySection(
            title: 'Equipment Training',
            videos: [
              _VideoCard(
                title: 'Using Modern Balers',
                duration: '15:20',
                thumbnail: 'https://example.com/thumbnail3.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
              _VideoCard(
                title: 'Harvester Operation Guide',
                duration: '18:45',
                thumbnail: 'https://example.com/thumbnail4.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
          _CategorySection(
            title: 'Best Practices',
            videos: [
              _VideoCard(
                title: 'Environmental Impact',
                duration: '10:15',
                thumbnail: 'https://example.com/thumbnail5.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
              _VideoCard(
                title: 'Economic Benefits',
                duration: '14:30',
                thumbnail: 'https://example.com/thumbnail6.jpg',
                onTap: () {
                  // TODO: Implement video playback
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  final String title;
  final List<_VideoCard> videos;

  const _CategorySection({
    required this.title,
    required this.videos,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 12),
        ...videos,
      ],
    );
  }
}

class _VideoCard extends StatelessWidget {
  final String title;
  final String duration;
  final String thumbnail;
  final VoidCallback onTap;

  const _VideoCard({
    required this.title,
    required this.duration,
    required this.thumbnail,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 120,
              height: 80,
              color: Colors.grey[300],
              child: const Icon(Icons.play_circle_outline, size: 40),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.timer, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          duration,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}