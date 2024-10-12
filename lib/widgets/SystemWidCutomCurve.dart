import 'package:flutter/material.dart';

class MyCustomClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // TODO: implement getClip
    double h = size.height;
    double w = size.width;
    final path = Path();
    //1

    //2
    // path.lineTo(0, w);
    // path.lineTo(w, h);
    path.quadraticBezierTo(w * 0.5, h -100, w, 0);
    // path.lineTo(0, 0);
    path.close();

    return path;
  }

  // @override
  // Path getClip(Size size) {
  //   var path = Path();
  //   path.lineTo(0, 0);
  //   path.lineTo(0, size.height - 40);
  //   path.quadraticBezierTo(
  //       size.width / 4, size.height, size.width / 2, size.height);
  //   path.quadraticBezierTo(
  //       size.width - size.width / 4, size.height, size.width, size.height - 40);
  //   path.lineTo(size.width, 0);
  //   path.lineTo(0, 0);
  //   return path;
  // }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return true;
  }

}