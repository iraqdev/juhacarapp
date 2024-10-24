import 'package:flutter/material.dart';

class GradientContainer extends StatelessWidget {
  final Widget child;

  const GradientContainer({required this.child, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height*0.40,
      width:  MediaQuery.of(context).size.width,

      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withOpacity(0.8), // اللون الغامق
            Colors.transparent, // الانتقال إلى الشفافية
          ],
        ),
      ),
      // child: child,
    );
  }
}
