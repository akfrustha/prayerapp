import 'package:flutter/material.dart';
import 'package:prayerapp/appcolor.dart';

class SettingsScreen extends StatefulWidget {
  final Map<String, String>? user;
  final VoidCallback? onBack;
  final VoidCallback? onLogout;

  const SettingsScreen({
    super.key,
    this.user,
    this.onBack,
    this.onLogout,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;
  String location = 'dubai';
  String language = 'english';
  String sound = 'adhan';


//rustha



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkMode ?Colors.grey[900] : const Color.fromARGB(255, 242, 242, 239),
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.indigo,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          // fallback if no back callback is provided
          onPressed: widget.onBack ?? () => Navigator.pop(context),
        ),
      ),

      body: ListView(
        
        padding: const EdgeInsets.all(16),
        children: [
        //  const SizedBox(
        //    const backgroundColor:Colors.indigo
        //  ),
          
          
          if (widget.user != null)
          
            Card(
              color: Colors.indigo.shade50,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(widget.user!['name'] ?? 'User'),
                subtitle: Text(widget.user!['email'] ?? ''),
              ),
            ),
   
          const SizedBox(height: 20),
          
          const Text("Location & Time",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Location", style: TextStyle(fontSize: 16)),
                  DropdownButton<String>(
                    value: location,
                    isExpanded: true,
                    onChanged: (val) {
                      setState(() {
                        location = val!;
                      });
                    },
                    items: const [
                      DropdownMenuItem(value: 'new-york', child: Text('New York, USA')),
                      DropdownMenuItem(value: 'london', child: Text('London, UK')),
                      DropdownMenuItem(value: 'dubai', child: Text('Dubai, UAE')),
                      DropdownMenuItem(value: 'istanbul', child: Text('Istanbul, Turkey')),
                      DropdownMenuItem(value: 'jakarta', child: Text('Jakarta, Indonesia')),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Text("App Preferences",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          Card(
              elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Language", style: TextStyle(fontSize: 16)),
                      DropdownButton<String>(
                        value: language,
                        onChanged: (val) {
                          setState(() {
                            language = val!;
                          });
                        },
                        items: const [
                          DropdownMenuItem(value: 'english', child: Text('English')),
                          DropdownMenuItem(value: 'arabic', child: Text('العربية (Arabic)')),
                          DropdownMenuItem(value: 'urdu', child: Text('اردو (Urdu)')),
                          DropdownMenuItem(value: 'turkish', child: Text('Türkçe (Turkish)')),
                          DropdownMenuItem(value: 'indonesian', child: Text('Bahasa Indonesia')),
                        ],
                      ),
                    ],
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text("Dark Mode"),
                    value: darkMode,
                    onChanged: (val) {
                      setState(() {
                        darkMode = val;
                      });
                    },
                    secondary: const Icon(Icons.dark_mode),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          const Text("Notifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          Card(
              elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text("Prayer Notifications"),
                    value: notifications,
                    onChanged: (val) {
                      setState(() {
                        notifications = val;
                      });
                    },
                    secondary: const Icon(Icons.notifications_active),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Reminder Sound", style: TextStyle(fontSize: 16)),
                      DropdownButton<String>(
                        value: sound,
                        onChanged: (val) {
                          setState(() {
                            sound = val!;
                          });
                        },
                        items: const [
                          DropdownMenuItem(value: 'adhan', child: Text('Adhan')),
                          DropdownMenuItem(value: 'bell', child: Text('Bell')),
                          DropdownMenuItem(value: 'chime', child: Text('Chime')),
                          DropdownMenuItem(value: 'silent', child: Text('Silent')),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (widget.user != null && widget.user!['email'] != 'guest@prayerconnect.com')
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Card(
                color: Colors.red[50],
                child: ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text("Logout", style: TextStyle(color: Colors.red)),
                  onTap: widget.onLogout ?? () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ),

          const SizedBox(height: 40),
          const Center(
            child: Column(
              children: [
                Text("Prayer Connect v1.0.0", style: TextStyle(color: Colors.grey)),
                Text("© 2025 All rights reserved", style: TextStyle(color: Colors.grey)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
