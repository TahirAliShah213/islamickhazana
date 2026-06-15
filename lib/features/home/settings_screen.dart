import 'dart:ui';


import 'package:flutter/material.dart';
import 'package:islamickhazana/features/home/privacy_policy_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../main.dart';
import '../../widgets/gradient_background.dart';
import 'favorites_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  String appVersion = "";

  @override
  void initState() {
    super.initState();
    loadVersion();
  }

  Future<void> loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      appVersion = info.version;
    });
  }

  Future<void> rateApp() async {
    final packageInfo = await PackageInfo.fromPlatform();
    String packageName = packageInfo.packageName;

    final Uri url = Uri.parse(
        "https://play.google.com/store/apps/details?id=$packageName");

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Settings"),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          children: [

            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text(
                "About",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Colors.transparent,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white.withOpacity(0.08),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                const Text(
                                  "Deen Guide",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  "Version $appVersion",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                const SizedBox(height: 16),

                                const Text(
                                  "This app provides daily duas and Islamic guidance.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.star_rate, color: Colors.white),
              title: const Text(
                "Rate App",
                style: TextStyle(color: Colors.white),
              ),
              onTap: rateApp,
            ),

            ListTile(
              leading: const Icon(Icons.privacy_tip, color: Colors.white),
              title: const Text(
                "Privacy Policy",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyScreen(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.white),
              title: const Text(
                "Favorites",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.share, color: Colors.white),
              title: const Text(
                "Share App",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () async {

                final packageInfo = await PackageInfo.fromPlatform();
                String packageName = packageInfo.packageName;

                String url =
                    "https://play.google.com/store/apps/details?id=$packageName";

                await SharePlus.instance.share(
                    ShareParams(
                      text: "🌙 Deen Guide - Learn Islam easily\n\nDownload now:\n$url",
                    ));
              },
            ),
          ],
        ),
      ),
    );
  }
}