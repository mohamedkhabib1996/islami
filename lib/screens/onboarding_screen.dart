import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../widgets/islami_header.dart';
import 'sebha_screen.dart';

class _OnboardingItem {
  const _OnboardingItem(this.title, this.image, [this.description]);

  final String title;
  final String image;
  final String? description;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _gold = Color(0xFFE2BE7F);
  static const _items = [
    _OnboardingItem('Welcome To Islmi App', 'welcome_calligraphy.png'),
    _OnboardingItem(
      'Welcome To Islami',
      'kabba.png',
      'We Are Very Excited To Have You In Our Community',
    ),
    _OnboardingItem(
      'Reading the Quran',
      'welcome.png',
      'Read, and your Lord is the Most Generous',
    ),
    _OnboardingItem(
      'Bearish',
      'bearish.png',
      'Praise the name of your Lord, the Most High',
    ),
    _OnboardingItem(
      'Holy Quran Radio',
      'radio.png',
      'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  final _controller = PageController();
  int _page = 0;
  bool _isOpeningSebha = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _items.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }
    if (_isOpeningSebha) return;
    _isOpeningSebha = true;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const SebhaScreen()),
    );
  }

  void _back() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: PageView.builder(
              key: const Key('onboardingPages'),
              controller: _controller,
              itemCount: _items.length,
              onPageChanged: (index) => setState(() => _page = index),
              itemBuilder: (context, index) => _buildPage(_items[index], index),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingItem item, int index) {
    return LayoutBuilder(
      builder: (context, limits) {
        final scale = limits.maxWidth / 430;
        final padding = 16 * scale;
        final imageHeight = math.min(415 * scale, limits.maxHeight * .455);

        // Match Figma's space-between layout; allow scrolling for large text
        // and short screens instead of clipping the title or navigation.
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: math.max(0, limits.maxHeight - 2 * padding),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 291 * scale,
                    height: 171 * scale,
                    child: const IslamiHeader(),
                  ),
                  Image.asset(
                    'assets/images/${item.image}',
                    width: 398 * scale,
                    height: imageHeight,
                    fit: BoxFit.contain,
                    cacheWidth: 1000,
                    excludeFromSemantics: true,
                  ),
                  Text(
                    item.title,
                    key: ValueKey('onboardingTitle$index'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _gold,
                      fontSize: 24 * scale,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (item.description != null)
                    Text(
                      item.description!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _gold,
                        fontSize: 20 * scale,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  _buildNavigation(index, scale),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavigation(int index, double scale) {
    final buttonStyle = TextButton.styleFrom(
      foregroundColor: _gold,
      padding: EdgeInsets.zero,
      minimumSize: const Size(64, 48),
      textStyle: TextStyle(
        fontFamily: 'JannaLT',
        fontWeight: FontWeight.w700,
        fontSize: 16 * scale,
      ),
    );

    return SizedBox(
      height: 48,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 64,
            child: index == 0
                ? null
                : TextButton(
                    key: index == _page
                        ? const Key('onboardingBackButton')
                        : null,
                    style:
                        buttonStyle.copyWith(alignment: Alignment.bottomLeft),
                    onPressed: _back,
                    child: const Text('Back'),
                  ),
          ),
          Semantics(
            label: 'Page ${index + 1} of ${_items.length}',
            child: ExcludeSemantics(
              child: Padding(
                padding: EdgeInsets.only(top: 18, bottom: 10 * scale),
                child: Row(
                  children: List.generate(_items.length, (dot) {
                    return Container(
                      width: (dot == index ? 18 : 8) * scale,
                      height: 8 * scale,
                      margin: EdgeInsets.symmetric(horizontal: 4 * scale),
                      decoration: BoxDecoration(
                        color: dot == index ? _gold : const Color(0xFF707070),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          TextButton(
            key: index == _page ? const Key('onboardingNextButton') : null,
            style: buttonStyle.copyWith(alignment: Alignment.bottomRight),
            onPressed: _next,
            child: Text(index == _items.length - 1 ? 'Finish' : 'Next'),
          ),
        ],
      ),
    );
  }
}
