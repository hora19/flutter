import 'package:flutter/material.dart';
import 'package:flutter1/about_us_page.dart';
import 'package:flutter1/challenges_you_page.dart';
import 'package:flutter1/load_points_page.dart';
import 'package:flutter1/login_page.dart';
import 'package:flutter1/pending_room.dart';
import 'package:flutter1/settings_page.dart';
import 'package:flutter1/view_player_profile.dart'; // <-- added import

class CustomDrawer extends StatelessWidget {
  final String currentPlayerId;

  const CustomDrawer({super.key, required this.currentPlayerId});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF1B0F33),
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

                  // ---------------- Pressable Player Name ----------------
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewPlayerProfilePage(
                            playerId: currentPlayerId,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "Player Name",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                      ),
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
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const LoadPointsPage()),
                );
              },
            ),

            _buildMenuItem(
              icon: Icons.history,
              text: "Match History",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PendingRoomPage(onUpdate: () {}),
                  ),
                );
              },
            ),

            _buildMenuItem(
              icon: Icons.info_outline,
              text: "About Us",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutUsPage(),
                  ),
                );
              },
            ),

            _buildMenuItem(
              icon: Icons.flash_on,
              text: "Challenges",
              color: Colors.deepPurpleAccent,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChallengesYouPage(currentPlayerId: currentPlayerId),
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
                  MaterialPageRoute(
                    builder: (context) => const SettingsPage(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),
            Divider(color: Colors.white.withOpacity(0.2)),
            const SizedBox(height: 10),

            _buildMenuItem(
              icon: Icons.logout,
              text: "Logout",
              color: Colors.redAccent,
              onTap: () {
                Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Reusable menu item ----------------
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
