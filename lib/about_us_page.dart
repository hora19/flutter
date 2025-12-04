import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'About JoinX',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'JoinX is the ultimate Free Fire match organizer designed to bring players together for fun and competitive gameplay.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              'Features:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // --------------------------- RICH TEXT ---------------------------

            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: '• App Purpose – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'JoinX helps players create and join Free Fire matches quickly, making game organization easy and hassle-free.\n\n',
                  ),

                  TextSpan(
                    text: '• Create Rooms – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Players can set up their own match rooms with just a few taps, deciding rules, time, and participants.\n\n',
                  ),

                  TextSpan(
                    text: '• Join Matches – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Join rooms created by friends or other players instantly and never miss a battle.\n\n',
                  ),

                  TextSpan(
                    text: '• Seamless Gameplay – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Enjoy smooth transitions between creating, joining, and playing matches without delays or crashes.\n\n',
                  ),

                  TextSpan(
                    text: '• Points & Rewards – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Track your earned points or rewards from matches to show your progress and compete with friends.\n\n',
                  ),

                  TextSpan(
                    text: '• Player Community – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Connect with other Free Fire players, make new friends, and form squads for battles.\n\n',
                  ),

                  TextSpan(
                    text: '• Safe & Easy – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'JoinX offers a simple, user-friendly interface, ensuring a safe and easy gaming experience.\n\n',
                  ),

                  TextSpan(
                    text: '• Competitive Fun – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Play, compete, and enjoy exciting matches while improving your skills.\n\n',
                  ),

                  TextSpan(
                    text: '• Future Updates – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'If we hit our goal, we plan to conduct a full LAN event, giving players a real-life competitive experience. More features will also be added.\n\n',
                  ),

                  TextSpan(
                    text: '• Support & Feedback – ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'We value our users! Report issues or share suggestions so we can continue improving JoinX.\n\n',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
