import 'dart:math';

import 'package:flutter/material.dart';
import 'package:islamickhazana/features/home/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../model/dua_model.dart';
import '../../services/dua_service.dart';
import '../../widgets/dua_page_view.dart';
import '../../widgets/gradient_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  late Future<List<DuaModel>> _duasFuture;
  late PageController _pageController;
  int _initialPage = 0;

  @override
  void initState() {
    super.initState();
    _duasFuture = DuaService.loadDuas();
    _pageController = PageController(initialPage: _initialPage);
    _loadDailyIndex();
  }

  Future<void> _loadDailyIndex() async {
    final duas = await _duasFuture;
    final index = await _getDailyRandomIndex(duas.length);

    setState(() {
      _initialPage = index;
      _pageController.jumpToPage(_initialPage);
    });
  }

  Future<int> _getDailyRandomIndex(int length) async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final savedDate = prefs.getString('dua_date');
    final savedIndex = prefs.getInt('dua_index');

    if (savedDate == today && savedIndex != null) {
      return savedIndex;
    } else {
      final randomIndex = Random().nextInt(length);
      await prefs.setString('dua_date', today);
      await prefs.setInt('dua_index', randomIndex);
      return randomIndex;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("Deen Guide"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          )
        ],
      ),

      body: GradientBackground(
        child: FutureBuilder<List<DuaModel>>(
          future: _duasFuture,
          builder: (context, snapshot) {

            if (!snapshot.hasData) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            return DuaPageView(
              duas: snapshot.data!,
            );
          },
        ),
      ),
    );
  }
}