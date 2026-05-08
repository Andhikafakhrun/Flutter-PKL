import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LookbookScreen extends StatefulWidget {
  const LookbookScreen({super.key});

  @override
  State<LookbookScreen> createState() => _LookbookScreenState();
}

class _LookbookScreenState extends State<LookbookScreen> {
  final PageController _pageController = PageController();
  Timer? _timer;

  final List<String> heroImages = [
    "assets/images/hero1.jpg",
    "assets/images/hero2.jpg",
    "assets/images/hero3.jpg",
  ];

  final List<String> lookbookImages = [
    "assets/images/look1.jpg",
    "assets/images/look2.jpg",
    "assets/images/look3.jpg",
    "assets/images/look4.jpg",
    "assets/images/look5.jpg",
  ];

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_pageController.hasClients) return;

      final currentPage = _pageController.page?.round() ?? 0;
      final nextPage =
          currentPage + 1 == heroImages.length ? 0 : currentPage + 1;

      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,

      // ================= APP BAR =================
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: colorScheme.surface,
        centerTitle: true,
        title: Text(
          'LOOKBOOK',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 2,
            color: const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ),

      // ================= BODY =================
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // ================= HERO SLIDER =================
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.70,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: heroImages.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Image.asset(
                      heroImages[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    );
                  },
                ),
              ),

              // DOT INDICATOR
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: heroImages.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      spacing: 8,
                      activeDotColor: Colors.white,
                      dotColor: Colors.white.withOpacity(0.4),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ================= TITLE =================
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 28, 16, 28),
            child: Text(
              "END OF SEASON 25",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
                color: colorScheme.onSurface,
              ),
            ),
          ),

          // ================= LOOKBOOK FEED =================
          ...lookbookImages.map(
            (path) => Image.asset(
              path,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ],
      ),
    );
  }
}
