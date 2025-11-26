import 'package:flutter/material.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  bool walletExpanded = false; // controls Wallet list expand/collapse
  bool profileExpanded = false; // optional, for profile sublist

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.purple),
            child: Center(
              child: Text('Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
          ),

          // ----- Profile Section -----
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            trailing: Icon(profileExpanded
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down),
            onTap: () {
              setState(() {
                profileExpanded = !profileExpanded;
              });
            },
          ),
          if (profileExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 40.0),
              child: Column(
                children: const [
                  ListTile(title: Text("View Profile")),
                  ListTile(title: Text("Edit Profile")),
                ],
              ),
            ),

          // ----- Wallet Section -----
          ListTile(
            leading: Stack(
              children: const [
                Icon(Icons.account_balance_wallet),
                Positioned(
                  right: 0,
                  top: 0,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      '5', // wallet badge count
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
            title: const Text("Wallet"),
            trailing: Icon(walletExpanded
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down),
            onTap: () {
              setState(() {
                walletExpanded = !walletExpanded;
              });
            },
          ),
          if (walletExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 40.0),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.add_circle),
                    title: const Text("Load Points"),
                    onTap: () {
                      // load points logic
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.redeem),
                    title: const Text("Redeem Points"),
                    onTap: () {
                      // redeem points logic
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.history),
                    title: const Text("Transaction History"),
                    onTap: () {
                      // transaction history logic
                    },
                  ),
                ],
              ),
            ),

          // ----- Feedback Section -----
          ListTile(
            leading: const Icon(Icons.feedback),
            title: const Text("Feedback"),
            onTap: () {
              // feedback logic
            },
          ),

          // ----- Badge Section -----
          ListTile(
            leading: Stack(
              children: const [
                Icon(Icons.emoji_events),
                Positioned(
                  right: 0,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      '3', // example badge number
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
            title: const Text("Badge"),
            onTap: () {
              // badge logic
            },
          ),
        ],
      ),
    );
  }
}
