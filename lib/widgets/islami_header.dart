import 'package:flutter/material.dart';

class IslamiHeader extends StatelessWidget {
  const IslamiHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Islami',
      image: true,
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 291,
          height: 171,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                top: 0,
                width: 291,
                height: 151,
                child: Image.asset(
                  'assets/images/Mosque-01.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  excludeFromSemantics: true,
                ),
              ),
              Positioned(
                left: 63,
                top: 75,
                // Kamali ink overhangs the original 166 px logical wordmark box.
                width: 180,
                height: 96,
                child: ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFC0A37C), Color(0xFFFFD482)],
                  ).createShader(bounds),
                  child: const Text(
                    'Islami',
                    textDirection: TextDirection.ltr,
                    textScaler: TextScaler.noScaling,
                    softWrap: false,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      fontFamily: 'Kamali',
                      fontSize: 80,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
