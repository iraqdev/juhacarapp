import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

class AnimationHalfAskJuha extends StatefulWidget {
  const AnimationHalfAskJuha({Key? key}) : super(key: key);

  @override
  State<AnimationHalfAskJuha> createState() => _AnimationHalfAskJuhaState();
}

class _AnimationHalfAskJuhaState extends State<AnimationHalfAskJuha> with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _controller;
  Alignment myAlignment = Alignment(-1.75, 1.5);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 30));
    _animation = Tween<double>(begin: 0, end: 2 * math.pi).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    double containerWidth = screenWidth /2;//* 0.95; // 95% of screen width
    double containerHeight = screenHeight * 0.12; // 12% of screen height
    double blurRadius = screenWidth * 0.02; // 2% of screen width
    double carWidth = screenWidth * 0.09; // 14% of screen width
    double carHeight = screenHeight * 0.06; // 9% of screen height
    double bigFontSize = screenWidth * 0.050; // 6.6% of screen width
    double smallFontSize = screenWidth * 0.040; // 4.6% of screen width
    double sidePadding = screenWidth * 0.08; // 9% of screen width
    double topPadding = screenHeight * 0.012; // 1.2% of screen height
    double secondTextTopPadding = screenHeight * 0.07; // 7% of screen height
    double circleSize = screenWidth * 0.25; // 25% of screen width

    return Container(
      width: containerWidth,
      height: containerHeight,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 2.75,
            strokeAlign: BorderSide.strokeAlignOutside,
            color: const Color(0x4C6C32FD),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        gradient: SweepGradient(
          center: myAlignment,
          startAngle: _animation.value,
          endAngle: _animation.value + (2 * math.pi),
          tileMode: TileMode.repeated,
          colors: const [
            Color(0xFF10110F),
            Color(0xFF172EB4),
            Color(0xFF10110F),
            Color(0xFF2C40AD),
            Color(0xFF10110F),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 40,
            left: containerWidth-30,
            child: Container(
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            left: containerWidth-30,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: blurRadius, sigmaY: blurRadius),
                child: Container(
                  width: containerWidth,
                  height: containerHeight,
                  decoration: ShapeDecoration(
                    color: const Color(0x4C6C32FD).withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 2.75,
                        strokeAlign: BorderSide.strokeAlignOutside,
                        color: const Color(0x4C6C32FD),
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: topPadding,
            right: sidePadding,
            child: Column(
              children: [
                Image.asset(
                  "assets/juhacarimg/car.png",
                  width: carWidth,
                  height: carHeight,
                ),
                Text(
                  '!اسال جحا',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: const Color(0xFFE8F4FE),
                    fontSize: bigFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // Positioned(
          //   top: topPadding + 12, // Add some additional padding
          //   right: sidePadding + carWidth + 10, // Adjust the position based on the car width
          //   child: Text(
          //     '!اسال جحا',
          //     textAlign: TextAlign.right,
          //     style: TextStyle(
          //       color: const Color(0xFFE8F4FE),
          //       fontSize: bigFontSize,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          // ),
          // Positioned(
          //   top: secondTextTopPadding,
          //   right: sidePadding + carWidth + 10, // Adjust the position based on the car width
          //   child: Text(
          //     'استشر خبراء مراكز الصيانة المعتمدين',
          //     textAlign: TextAlign.right,
          //     style: TextStyle(
          //       color: const Color(0xFFE8F4FE),
          //       fontSize: smallFontSize,
          //       fontWeight: FontWeight.w800,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
