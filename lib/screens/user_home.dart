import 'package:flutter/material.dart';
import 'buy_parali_page.dart';
import 'sell_parali_page.dart';
import 'machine_rentals_page.dart';
import 'report_burning_page.dart';
import 'profile_page.dart';
import 'kisan_kendra_page.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvoked: (didPop) {
        if (!didPop) {
          setState(() {
            _selectedIndex = 0;
          });
        }
      },
      child: Scaffold(
        appBar: _selectedIndex == 0
            ? AppBar(
                // Location Pointer Implementation
                title: GestureDetector(
                  onTap: () {
                    // TODO: Open location picker
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.location_on,
                              color: Colors.deepOrange, size: 20),
                          const SizedBox(width: 4),
                          const Text(
                            'Punjab, India', // Placeholder location
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down,
                              color: Colors.black, size: 20),
                        ],
                      ),
                    ],
                  ),
                ),
                centerTitle: false,
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.black,
                elevation: 0,
                actions: [
                  PopupMenuButton<String>(
                    // Language Menu Icon Update
                    icon: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: SizedBox(
                        width: 28,
                        height: 28,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 0,
                              left: 2,
                              child: Text(
                                'A',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 2,
                              child: Text(
                                'अ',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 2,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Text(
                                  'ੳ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    onSelected: (String language) {
                      if (language == 'Punjabi') {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Punjabi coming soon')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text('Language changed to $language')),
                        );
                      }
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                      const PopupMenuItem<String>(
                        value: 'English',
                        height: 40,
                        child: Row(
                          children: [
                            Text('A',
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold)),
                            SizedBox(width: 12),
                            Text('English'),
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'Hindi',
                        height: 40,
                        child: Row(
                          children: [
                            Text('अ',
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold)),
                            SizedBox(width: 12),
                            Text('Hindi'),
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'Punjabi',
                        height: 40,
                        child: Row(
                          children: [
                            Text('ੳ',
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold)),
                            SizedBox(width: 12),
                            Text('Punjabi'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 12.0),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ProfilePage()),
                        );
                      },
                      icon: const CircleAvatar(
                        backgroundColor: Colors.orange,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              )
            : null, // Hide AppBar for Kisan Kendra as it has its own Scaffold
        body: IndexedStack(
          index: _selectedIndex,
          children: [
            // Home View
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Hotspot Region Card Implementation
                          const _HotspotCard(
                            status: HotspotStatus.safe, // Default/Mock status
                            regionName: 'Current Region',
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Choose an action',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          _FeatureButton(
                            icon: Icons.shopping_bag_outlined,
                            label: 'Buy Parali',
                            color: Colors.orange,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const BuyParaliPage()),
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          _FeatureButton(
                            icon: Icons.sell_outlined,
                            label: 'Sell Parali',
                            color: Colors.deepOrange,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const SellParaliPage()),
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          _FeatureButton(
                            icon: Icons.event_seat_outlined,
                            label: 'Machine Rentals',
                            color: Colors.teal,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const MachineRentalsPage()),
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          _FeatureButton(
                            icon: Icons.report_gmailerrorred_outlined,
                            label: 'Report Burning',
                            color: Colors.redAccent,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const ReportBurningPage()),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Kisan Kendra View
            const KisanKendraPage(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: Colors.white,
          selectedItemColor: _selectedIndex == 0 ? Colors.orange : Colors.green,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.storefront_outlined),
              activeIcon: Icon(Icons.storefront),
              label: 'Kisan Kendra',
            ),
          ],
        ),
      ),
    );
  }
}

enum HotspotStatus { safe, caution, danger }

class _HotspotCard extends StatelessWidget {
  final HotspotStatus status;
  final String regionName;

  const _HotspotCard({
    required this.status,
    required this.regionName,
  });

  @override
  Widget build(BuildContext context) {
    Color cardColor;
    Color textColor;
    IconData icon;
    String statusText;
    String description;

    switch (status) {
      case HotspotStatus.safe:
        cardColor = Colors.green.shade50;
        textColor = Colors.green.shade800;
        icon = Icons.check_circle_outline;
        statusText = 'Safe Zone';
        description = 'No active parali burning detected nearby.';
        break;
      case HotspotStatus.caution:
        cardColor = Colors.orange.shade50;
        textColor = Colors.orange.shade800;
        icon = Icons.warning_amber_rounded;
        statusText = 'Caution Zone';
        description = 'Moderate parali burning activity nearby.';
        break;
      case HotspotStatus.danger:
        cardColor = Colors.red.shade50;
        textColor = Colors.red.shade800;
        icon = Icons.error_outline;
        statusText = 'Red Zone';
        description = 'High parali burning activity detected!';
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: textColor, size: 24),
              const SizedBox(width: 8),
              Text(
                statusText,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'LIVE',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(color: textColor.withOpacity(0.8), fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _FeatureButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FeatureButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 16),
              Text(
                label,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Icon(Icons.arrow_forward_ios, color: color.withOpacity(0.5)),
            ],
          ),
        ),
      ),
    );
  }
}
