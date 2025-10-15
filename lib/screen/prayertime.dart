import 'package:flutter/material.dart';

class PrayerTimesPage extends StatelessWidget {
  final Function(String, String) onSelectPrayer;

  const PrayerTimesPage({Key? key, required this.onSelectPrayer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prayer Times")),
      body: ListView(
        children: [
          ListTile(
            title: const Text("Fajr"),
            subtitle: const Text("05:15 AM"),
            onTap: () => onSelectPrayer("Fajr", "05:15 AM"),
          ),
          ListTile(
            title: const Text("Dhuhr"),
            subtitle: const Text("12:15 PM"),
            onTap: () => onSelectPrayer("Dhuhr", "12:15 PM"),
          ),
          ListTile(
            title: const Text("Asr"),
            subtitle: const Text("04:15 PM"),
            onTap: () => onSelectPrayer("Asr", "04:15 PM"),
          ),
          ListTile(
            title: const Text("Maghrib"),
            subtitle: const Text("06:30 PM"),
            onTap: () => onSelectPrayer("Maghrib", "06:30 PM"),
          ),
          ListTile(
            title: const Text("Isha"),
            subtitle: const Text("07:45 PM"),
            onTap: () => onSelectPrayer("Isha", "07:45 PM"),
          ),
        ],
      ),
    );
  }
}
