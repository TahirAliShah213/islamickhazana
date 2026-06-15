import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../model/namaz_step_model.dart';
import '../../widgets/gradient_background.dart';

class WazuScreen extends StatefulWidget {
  const WazuScreen({super.key});

  @override
  State<WazuScreen> createState() => _WazuScreenState();
}

class _WazuScreenState extends State<WazuScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  Future<List<NamazStepModel>> loadSteps() async {
    final String data =
    await rootBundle.loadString('assets/json/wazu_steps.json');
    final List jsonResult = json.decode(data);
    return jsonResult.map((e) => NamazStepModel.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true, // allow gradient behind AppBar
        appBar: AppBar(
          title: const Text("Wazu Guide"),
          backgroundColor: Colors.transparent, // transparent AppBar
          elevation: 0, // remove shadow
        ),
        body: FutureBuilder<List<NamazStepModel>>(
          future: loadSteps(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final steps = snapshot.data!;

            return PageView.builder(
              controller: _controller,
              itemCount: steps.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final step = steps[index];

                return Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        step.imagePath,
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 40),
                      Text(
                        step.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        step.description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}