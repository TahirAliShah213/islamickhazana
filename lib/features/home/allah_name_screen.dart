import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../model/allah_name_model.dart';
import '../../widgets/gradient_background.dart';

class AllahNamesScreen extends StatefulWidget {
  const AllahNamesScreen({super.key});

  @override
  State<AllahNamesScreen> createState() => _AllahNamesScreenState();
}

class _AllahNamesScreenState extends State<AllahNamesScreen> {
  late final PageController _controller;
  int currentIndex = 0;
  List<AllahName> _names = [];

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.92);
    _loadNames();
  }

  Future<void> _loadNames() async {
    try {
      final String data =
      await rootBundle.loadString('assets/json/allah_names.json');
      final List jsonResult = json.decode(data);
      setState(() {
        _names = jsonResult.map((e) => AllahName.fromJson(e)).toList();
      });
    } catch (e) {
      debugPrint("Error loading Allah names: $e");
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildNameCard(AllahName name) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(25),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F2027), Color(0xFF2C5364)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white38),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    name.arabic,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    name.transliteration,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: Colors.white70),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    name.meaning,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Benefit: ${name.benefit}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.white54),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("99 Names of Allah"),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: _names.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Column(
          children: [
            const SizedBox(height: 20),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _names.length,
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                itemBuilder: (context, index) =>
                    _buildNameCard(_names[index]),
              ),
            ),
            const SizedBox(height: 20),
            if (_names.isNotEmpty)
              SmoothPageIndicator(
                controller: _controller,
                count: _names.length,
                effect: ScrollingDotsEffect(
                  activeDotColor: Colors.white,
                  dotColor: Colors.white38,
                  dotHeight: 10,
                  dotWidth: 10,
                  spacing: 6,
                  radius: 8,
                  maxVisibleDots: 9,
                  fixedCenter: true,
                ),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}