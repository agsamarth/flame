import 'package:flutter/material.dart';

class KisanKendraPage extends StatelessWidget {
  const KisanKendraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Kisan Kendra'),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          automaticallyImplyLeading: false, // Hide back button if pushed directly
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Videos', icon: Icon(Icons.play_lesson)),
              Tab(text: 'Govt Subsidies', icon: Icon(Icons.account_balance)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _VideosTab(),
            _SubsidiesTab(),
          ],
        ),
      ),
    );
  }
}

class _VideosTab extends StatelessWidget {
  const _VideosTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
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
      ],
    );
  }
}

class _SubsidiesTab extends StatelessWidget {
  const _SubsidiesTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SubsidyCard(
          title: 'Parali Management Subsidy',
          description: 'Get up to 50% subsidy on balers and super seeders.',
          deadline: 'Apply by: 30 Nov 2025',
          amount: '₹50,000 - ₹1,50,000',
          onTap: () {},
        ),
        _SubsidyCard(
          title: 'Happy Seeder Scheme',
          description: 'Special subsidy for small farmers adopting Happy Seeder technology.',
          deadline: 'Apply by: 15 Dec 2025',
          amount: '80% of cost',
          onTap: () {},
        ),
        _SubsidyCard(
          title: 'Custom Hiring Centre (CHC)',
          description: 'Financial assistance for setting up CHCs for crop residue management.',
          deadline: 'Open all year',
          amount: 'Up to ₹10 Lakhs',
          onTap: () {},
        ),
      ],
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

class _SubsidyCard extends StatelessWidget {
  final String title;
  final String description;
  final String deadline;
  final String amount;
  final VoidCallback onTap;

  const _SubsidyCard({
    required this.title,
    required this.description,
    required this.deadline,
    required this.amount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Text(
                      'Govt Scheme',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(color: Colors.grey[700], fontSize: 14),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.orange[700]),
                  const SizedBox(width: 4),
                  Text(
                    deadline,
                    style: TextStyle(
                      color: Colors.orange[700],
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    amount,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
