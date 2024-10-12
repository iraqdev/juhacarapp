import 'package:flutter/material.dart';

class MyCustomClipPathForBack extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // // TODO: implement getClip
    // double h = size.height;
    // double w = size.width;
    // final path = Path();
    Path path0 = Path();
    path0.moveTo(size.width*0.0008333,0);
    path0.lineTo(size.width*0.0008333,size.height*0.2442857);
    path0.quadraticBezierTo(size.width*0.5315917,size.height*0.2414571,size.width*0.7083333,size.height*0.2411571);
    path0.quadraticBezierTo(size.width*0.8873083,size.height*0.2263000,size.width,size.height*0.0024286);

    path0.close();

    return path0;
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