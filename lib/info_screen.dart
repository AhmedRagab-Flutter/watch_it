import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Info"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            infoButton(
              title: "Facebook",
              icon: Icons.facebook,
              onTap: () {
                openUrl("https://facebook.com/");
              },
            ),

            infoButton(
              title: "WhatsApp",
              icon: Icons.message,
              onTap: () {
                openUrl("https://wa.me/201000000000");
              },
            ),

            infoButton(
              title: "YouTube",
              icon: Icons.play_circle_fill,
              onTap: () {
                openUrl("https://youtube.com/");
              },
            ),

            infoButton(
              title: "About Developer",
              icon: Icons.person,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return const AlertDialog(
                      title: Text("About Developer"),
                      content: Text("Developed by Ahmed"),
                    );
                  },
                );
              },
            ),

            infoButton(
              title: "Privacy Policy",
              icon: Icons.privacy_tip,
              onTap: () {
                openUrl("https://example.com/privacy");
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget infoButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        width: double.infinity,
        height: 55,

        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Text(title, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
