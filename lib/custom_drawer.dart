import 'package:flutter/material.dart';
import 'package:flutter1/about_us_page.dart';
import 'package:flutter1/load_points_page.dart';
import 'package:flutter1/pending_room.dart';
import 'package:flutter1/settings_page.dart';


class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF1B0F33), // dark purple theme
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ------------------ HEADER ------------------
            Container(
              padding: const EdgeInsets.symmetric(vertical: 35),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF6E4AFF),
                    Color(0xFF9C7BFF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  // Profile Circle (Default FB Style but Attractive)
                  CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: Icon(
                      Icons.person,
                      size: 55,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Guest User",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Welcome!",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ------------------ MENU ITEMS ------------------

            _buildMenuItem(
              icon: Icons.home,
              text: "Home",
              onTap: () => Navigator.pop(context),
            ),

            _buildMenuItem(
              icon: Icons.add,
              text: "Load Points",
              onTap: () {
                Navigator.pop(context); // close drawer first
                Navigator.push(
                  context,
                   MaterialPageRoute(
                    builder: (context) => const LoadPointsPage(),
               ),  
             );
                    },
             ),

            _buildMenuItem(
  icon: Icons.history,
  text: "Match History",
  onTap: () {
    Navigator.pop(context); // close drawer first
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PendingRoomPage(
          onUpdate: () {}, // empty function since you only want to open page
        ),
      ),
    );
  },
),
            _buildMenuItem(
              icon: Icons.info_outline,
              text: "About Us",
              onTap: () {
                Navigator.pop(context); //This close drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutUsPage(),
                  ),
                );
              },
            ),

            _buildMenuItem(
              icon: Icons.settings,
              text: "Settings",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
              },
            ),

            const SizedBox(height: 20),

            Divider(color: Colors.white.withOpacity(0.2)),

            const SizedBox(height: 10),

            // Logout
            _buildMenuItem(
              icon: Icons.logout,
              text: "Logout",
              color: Colors.redAccent,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Reusable menu item widget ----------------
  Widget _buildMenuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return ListTile(
      leading: Icon(icon, color: color, size: 28),
      title: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
