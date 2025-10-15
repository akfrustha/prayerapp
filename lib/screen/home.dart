import 'package:flutter/material.dart';
import 'package:prayerapp/screen/prayertime.dart';
import 'package:prayerapp/screen/qiblapage.dart';
import 'package:prayerapp/screen/duvapage.dart';

class MainPage extends StatefulWidget {
  final String? selectedPrayer; // to identify which prayer page was opened
  final String? selectedTime;

  const MainPage({Key? key, this.selectedPrayer, this.selectedTime}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  String currentPrayer = "Asr";
  String currentTime = "16:15 | 0h 22m";

  @override
  void initState() {
    super.initState();
    // Update based on navigation (when user comes back from prayer page)
    if (widget.selectedPrayer != null && widget.selectedTime != null) {
      currentPrayer = widget.selectedPrayer!;
      currentTime = widget.selectedTime!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prayer App')),
      body: Column(
        children: [
          // Prayer Info Card
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.grey.shade300, blurRadius: 5),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Next Prayer', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text(
                  currentPrayer,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(currentTime),
                const LinearProgressIndicator(value: 0.5),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick Access Buttons
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: [
                QuickAccessButton(
                  icon: Icons.access_time,
                  label: 'Fajr',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PrayerTimesPage(
                          onSelectPrayer: (name, time) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MainPage(
                                  selectedPrayer: name,
                                  selectedTime: time,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.access_time_filled,
                  label: 'Maghrib',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PrayerTimesPage(
                          onSelectPrayer: (name, time) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MainPage(
                                  selectedPrayer: name,
                                  selectedTime: time,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.menu_book,
                  label: 'Dua & Quran',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DuaQuranPage()),
                    );
                  },
                ),
                QuickAccessButton(
                  icon: Icons.explore,
                  label: 'Qibla',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => QiblaPage()),
                    );
                  },
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class QuickAccessButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const QuickAccessButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: Colors.green),
              const SizedBox(height: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
