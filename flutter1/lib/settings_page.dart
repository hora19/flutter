import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;
  bool notificationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),

        children: [

          // ---------------- PROFILE ----------------
          ListTile(
            leading: const Icon(Icons.person, size: 30),
            title: const Text("Profile"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // navigate to Profile Page
            },
          ),
          const Divider(),

          // ---------------- CHANGE PASSWORD ----------------
          ListTile(
            leading: const Icon(Icons.lock, size: 30),
            title: const Text("Change Password"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              // navigate to change password page
            },
          ),
          const Divider(),

          // ---------------- DARK MODE ----------------
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode, size: 30),
            title: const Text("Dark Mode"),
            value: isDarkMode,
            onChanged: (value) {
              setState(() {
                isDarkMode = value;
              });
              // Add your theme provider logic here
            },
          ),
          const Divider(),

          // ---------------- NOTIFICATION ----------------
          SwitchListTile(
            secondary: const Icon(Icons.notifications_active, size: 30),
            title: const Text("Notifications"),
            value: notificationEnabled,
            onChanged: (value) {
              setState(() {
                notificationEnabled = value;
              });
            },
          ),
          const Divider(),

          // ---------------- ABOUT APP ----------------
          ListTile(
            leading: const Icon(Icons.info, size: 30),
            title: const Text("About App"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("About This App"),
                    content: const Text(
                      "This is your gaming app developed with Flutter.\nVersion: 1.0.0",
                    ),
                    actions: [
                      TextButton(
                        child: const Text("OK"),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          const Divider(),

          // ---------------- LOGOUT ----------------
          ListTile(
            leading: const Icon(Icons.logout, size: 30, color: Colors.red),
            title: const Text(
              "Logout",
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Logout"),
                    content: const Text("Are you sure you want to logout?"),
                    actions: [
                      TextButton(
                        child: const Text("Cancel"),
                        onPressed: () => Navigator.pop(context),
                      ),
                      TextButton(
                        child: const Text("Logout"),
                        onPressed: () {
                          Navigator.pop(context);
                          // Add logout logic
                        },
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
