import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../widgets/islami_header.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  static const _gold = Color(0xFFE2BE7F);
  static const _dark = Color(0xFF202020);
  static const _azkar = ['سبحان الله', 'الحمد لله', 'الله أكبر'];
  static const _counterStyle = TextStyle(
    fontFamily: 'JannaLT',
    fontWeight: FontWeight.w700,
    fontSize: 36,
    color: Colors.white,
  );

  int _taps = 0;

  int get _count => _taps == 0 ? 0 : ((_taps - 1) % 33) + 1;

  String get _dhikr => _azkar[_taps == 0 ? 0 : ((_taps - 1) ~/ 33) % 3];

  void _increment() => setState(() => _taps++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _dark,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;
            final scale = math.min(width / 430, height / 932);
            final navigationHeight = 80 * scale;
            final contentHeight = height - navigationHeight;

            return Stack(
              children: [
                Positioned.fill(
                  bottom: navigationHeight,
                  child: Image.asset(
                    'assets/images/sebha_background.png',
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                Positioned(
                  left: (width - 430 * scale) / 2,
                  top: (contentHeight - 852 * scale) / 2,
                  width: 430 * scale,
                  height: 852 * scale,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: SizedBox(
                      width: 430,
                      height: 852,
                      child: Stack(
                        children: [
                          const Positioned(
                            left: 70,
                            top: 30,
                            width: 291,
                            height: 171,
                            child: IslamiHeader(),
                          ),
                          const Positioned(
                            left: 58,
                            top: 217,
                            width: 316,
                            height: 67,
                            child: Center(
                              child: Text(
                                'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.center,
                                style: _counterStyle,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 26,
                            top: 300,
                            width: 379,
                            height: 460,
                            child: _buildBeads(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: navigationHeight,
                  child: ColoredBox(
                    color: _gold,
                    child: Center(
                      child: SizedBox(
                        width: 430 * scale,
                        height: navigationHeight,
                        child: const FittedBox(
                          fit: BoxFit.contain,
                          child: _NavigationArtwork(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBeads() {
    return Semantics(
      key: const Key('sebhaTapArea'),
      button: true,
      label: 'سبّح',
      value: '$_dhikr، $_count',
      onTap: _increment,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: _increment,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 117,
              top: 0,
              width: 145,
              height: 86,
              child: Image.asset(
                'assets/images/sebha_head.png',
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
            Positioned(
              left: 0,
              top: 79,
              width: 379,
              height: 381,
              child: AnimatedRotation(
                turns: _taps / 33,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                child: Image.asset(
                  'assets/images/sebha_body.png',
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
              ),
            ),
            Positioned(
              left: 112,
              top: 213,
              width: 156,
              height: 75.5,
              child: Center(
                child: Text(
                  _dhikr,
                  key: const Key('dhikrText'),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: _counterStyle,
                ),
              ),
            ),
            Positioned(
              left: 167,
              top: 288,
              width: 45,
              height: 76,
              child: Center(
                child: Text(
                  '$_count',
                  key: const Key('counterValue'),
                  textAlign: TextAlign.center,
                  style: _counterStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// The assignment implements Sebha only; the other tab icons are visual context.
class _NavigationArtwork extends StatelessWidget {
  const _NavigationArtwork();

  static const _icons = [
    'nav_quran.png',
    'nav_hadith.png',
    'nav_sebha.png',
    'nav_radio.png',
    'nav_time.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Sebha',
      selected: true,
      child: ExcludeSemantics(
        child: SizedBox(
          width: 430,
          height: 80,
          child: Row(
            children: List.generate(_icons.length, (index) {
              final selected = index == 2;
              return SizedBox(
                width: 86,
                height: 80,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    if (selected)
                      Positioned(
                        top: 9,
                        width: 60,
                        height: 38,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: const Color(0x99202020),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    Positioned(
                      top: 13,
                      width: 30,
                      height: 30,
                      child: Image.asset(
                        'assets/images/${_icons[index]}',
                        color:
                            selected ? Colors.white : const Color(0xFF202020),
                        colorBlendMode: BlendMode.srcIn,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    if (selected)
                      const Positioned(
                        top: 45,
                        child: Text(
                          'Sebha',
                          style: TextStyle(
                            fontFamily: 'JannaLT',
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
