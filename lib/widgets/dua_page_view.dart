import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../model/dua_model.dart';
import 'dua_card.dart';

class DuaPageView extends StatefulWidget {
  final List<DuaModel> duas;

  const DuaPageView({super.key, required this.duas});

  @override
  State<DuaPageView> createState() => _DuaPageViewState();
}

class _DuaPageViewState extends State<DuaPageView> {
  late final PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Column(
        children: [
          const Spacer(),

          // Dua Card Slider
          SizedBox(
            height: screenHeight * 0.45,
            child: PageView.builder(
              controller: controller,
              physics: const BouncingScrollPhysics(),
              padEnds: false,
              itemCount: widget.duas.length,
              itemBuilder: (context, index) {
                return Center(
                  child: DuaCard(dua: widget.duas[index]),
                );
              },
            ),
          ),

          const SizedBox(height: 25),

          // SmoothPageIndicator — no AnimatedBuilder needed
          if (controller.hasClients || true) // controller is attached at this point
            SmoothPageIndicator(
              controller: controller,
              count: widget.duas.length,
              effect: ScrollingDotsEffect(
                activeDotColor: Colors.white,
                dotColor: Colors.white38,
                dotHeight: 10,
                dotWidth: 10,
                spacing: 6,
                radius: 8,
                maxVisibleDots: 9, // must be odd
                fixedCenter: true,
              ),
            ),

          const Spacer(),
        ],
      ),
    );
  }
}