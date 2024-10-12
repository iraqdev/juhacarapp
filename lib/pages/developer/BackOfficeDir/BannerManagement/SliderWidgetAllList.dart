// import 'dart:async';
//
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
//
// class SliderListAll extends StatefulWidget {
//   const SliderListAll({super.key});
//
//   @override
//   _SliderListAllState createState() => _SliderListAllState();
// }
//
// class _SliderListAllState extends State<SliderListAll>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _animation;
//   final CarouselController _carouselController = CarouselController();
//
//   mySliderAnimation(){
//     _animation =
//         Tween<double>(begin: 0.2, end: 1).animate(_animationController);
//     Timer.periodic(const Duration(seconds: 3), (timer) async {
//       _animation =
//           Tween<double>(begin: 0.2, end: 1).animate(_animationController);
//       _animationController.forward();
//       await Future.delayed(const Duration(seconds: 2));
//
//       _animationController.animateBack(0.2, curve: Curves.decelerate);
//       await Future.delayed(const Duration(milliseconds: 300));
//
//       _carouselController.nextPage();
//     });
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//     );
//
//
//     mySliderAnimation();
//   }
//
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Container(
//           margin: const EdgeInsets.only(top: 20),
//           child: CarouselSlider(
//               carouselController: _carouselController,
//               items: [
//                 item_slider_ads(
//                   containerColor: Colors.black,
//                   // imageAsset:  ImageLinksConstant.enginImage,
//                   widgetSlider:
//                   Positioned(
//                       left: 10,
//                       top: -10,
//                       child: Image.asset(
//                         ImageLinksConstant.enginImage,
//                         width: 150,
//                       )),
//                   titleText: "محركات\n ذات كفاءة عالية",
//                 ),
//                 item_slider_ads(
//                   containerColor: Colors.redAccent,
//                   widgetSlider:
//                   Positioned(
//                       left: 30,
//                       top: -13,
//                       child: Image.asset(
//                         ImageLinksConstant.engine3Image,
//                         width: 120,
//                       )),
//                   // imageAsset: ImageLinksConstant.engine3Image,
//                   titleText: "محركات\n ذات كفاءة عالية",
//                 ),
//                 item_slider_ads(
//                   containerColor: Colors.blue,
//                   widgetSlider:
//                   Positioned(
//                       left: 20,
//                       top: -10,
//                       child: Image.asset(
//                         ImageLinksConstant.engine2Image,
//                         width: 120,
//                       )),
//                   // imageAsset:  ImageLinksConstant.engine2Image,
//                   titleText: "محركات\n ذات كفاءة عالية",
//                 ),
//                 // Stack(
//                 //   children: [
//                 //     Padding(
//                 //       padding: const EdgeInsets.all(5),
//                 //       child: Container(
//                 //           width: MediaQuery.of(context).size.width,
//                 //           height: 125,
//                 //           decoration: BoxDecoration(
//                 //               color: Colors.black,
//                 //               borderRadius: BorderRadius.circular(20)),
//                 //           child: Column(
//                 //             crossAxisAlignment: CrossAxisAlignment.end,
//                 //             mainAxisAlignment: MainAxisAlignment.start,
//                 //             children: [
//                 //               Container(
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 36, right: 36, top: 10),
//                 //                 child: const Text(
//                 //                   "محركات\n ذات كفاءة عالية",
//                 //                   textAlign: TextAlign.center,
//                 //                   style: TextStyle(
//                 //                       color: Colors.white,
//                 //                       height: 1.4,
//                 //                       fontWeight: FontWeight.bold,
//                 //                       fontSize: 18),
//                 //                 ),
//                 //               ),
//                 //               Container(
//                 //                 alignment: Alignment.topCenter,
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 45, right: 45, top: 10),
//                 //                 height: 30,
//                 //                 width: 100,
//                 //                 decoration: BoxDecoration(
//                 //                     boxShadow: [
//                 //                       BoxShadow(
//                 //                           offset: const Offset(0, 3.9),
//                 //                           blurRadius: 13.7,
//                 //                           color: ColorsConstant.appGreen
//                 //                               .withOpacity(0.7)),
//                 //                     ],
//                 //                     borderRadius: BorderRadius.circular(28),
//                 //                     color:   ColorsConstant.appGreen),
//                 //                 child: const Text(
//                 //                   "تسوق الان",
//                 //                   style: TextStyle(
//                 //                       color: Colors.white, fontSize: 16),
//                 //                 ),
//                 //               ),
//                 //             ],
//                 //           )),
//                 //     ),
//                 //     Positioned(
//                 //         left: 10,
//                 //         top: -10,
//                 //         child: Image.asset(
//                 //           ImageLinksConstant.enginImage,
//                 //           width: 150,
//                 //         )),
//                 //   ],
//                 // ),
//                 // Stack(
//                 //   children: [
//                 //     Padding(
//                 //         padding: const EdgeInsets.all(5),
//                 //         child: Container(
//                 //           height: 125,
//                 //           width: MediaQuery.of(context).size.width,
//                 //           decoration: BoxDecoration(
//                 //               color: Colors.redAccent,
//                 //               borderRadius: BorderRadius.circular(20)),
//                 //           child: Column(
//                 //             crossAxisAlignment: CrossAxisAlignment.end,
//                 //             mainAxisAlignment: MainAxisAlignment.start,
//                 //             children: [
//                 //               Container(
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 36, right: 36, top: 10),
//                 //                 child: const Text(
//                 //                   "محركات\n ذات كفاءة عالية",
//                 //                   textAlign: TextAlign.center,
//                 //                   style: TextStyle(
//                 //                       color: Colors.white,
//                 //                       height: 1.4,
//                 //                       fontWeight: FontWeight.bold,
//                 //                       fontSize: 18),
//                 //                 ),
//                 //               ),
//                 //               Container(
//                 //                 alignment: Alignment.topCenter,
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 45, right: 45, top: 10),
//                 //                 height: 30,
//                 //                 width: 100,
//                 //                 decoration: BoxDecoration(
//                 //                     boxShadow: [
//                 //                       BoxShadow(
//                 //                           offset: const Offset(0, 3.9),
//                 //                           blurRadius: 13.7,
//                 //                           color: ColorsConstant.appGreen
//                 //                               .withOpacity(0.7)),
//                 //                     ],
//                 //                     borderRadius: BorderRadius.circular(28),
//                 //                     color: ColorsConstant.appGreen),
//                 //                 child: const Text(
//                 //                   "تسوق الان",
//                 //                   style: TextStyle(
//                 //                       color: Colors.white, fontSize: 16),
//                 //                 ),
//                 //               ),
//                 //             ],
//                 //           ),
//                 //         )),
//                 //     Positioned(
//                 //         left: 30,
//                 //         top: -13,
//                 //         child: Image.asset(
//                 //           ImageLinksConstant.engine3Image,
//                 //           width: 120,
//                 //         )),
//                 //   ],
//                 // ),
//                 // Stack(
//                 //   children: [
//                 //     Padding(
//                 //         padding: const EdgeInsets.all(5),
//                 //         child: Container(
//                 //           height: 125,
//                 //           width: MediaQuery.of(context).size.width,
//                 //           decoration: BoxDecoration(
//                 //               color: ColorsConstant.appBlue,
//                 //               borderRadius: BorderRadius.circular(20)),
//                 //           child: Column(
//                 //             crossAxisAlignment: CrossAxisAlignment.end,
//                 //             mainAxisAlignment: MainAxisAlignment.start,
//                 //             children: [
//                 //               Container(
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 36, right: 36, top: 10),
//                 //                 child: const Text(
//                 //                   "محركات\n ذات كفاءة عالية",
//                 //                   textAlign: TextAlign.center,
//                 //                   style: TextStyle(
//                 //                       color: Colors.white,
//                 //                       height: 1.4,
//                 //                       fontWeight: FontWeight.bold,
//                 //                       fontSize: 18),
//                 //                 ),
//                 //               ),
//                 //               Container(
//                 //                 alignment: Alignment.topCenter,
//                 //                 margin: const EdgeInsets.only(
//                 //                     left: 45, right: 45, top: 10),
//                 //                 height: 30,
//                 //                 width: 100,
//                 //                 decoration: BoxDecoration(
//                 //                     boxShadow: [
//                 //                       BoxShadow(
//                 //                           offset: const Offset(0, 3.9),
//                 //                           blurRadius: 13.7,
//                 //                           color: ColorsConstant.appGreen
//                 //                               .withOpacity(0.7)),
//                 //                     ],
//                 //                     borderRadius: BorderRadius.circular(28),
//                 //                     color:ColorsConstant.appGreen),
//                 //                 child: const Text(
//                 //                   "تسوق الان",
//                 //                   style: TextStyle(
//                 //                       color: Colors.white, fontSize: 16),
//                 //                 ),
//                 //               ),
//                 //             ],
//                 //           ),
//                 //         )),
//                 //     Positioned(
//                 //         left: 20,
//                 //         top: -10,
//                 //         child: Image.asset(
//                 //           ImageLinksConstant.engine2Image,
//                 //           width: 120,
//                 //         )),
//                 //   ],
//                 // )
//               ],
//               options: CarouselOptions(
//                 height: 125,
//                 aspectRatio: 16 / 3,
//                 viewportFraction: 0.85,
//                 initialPage: 0,
//                 enableInfiniteScroll: true,
//                 reverse: false,
//                 autoPlay: false,
//                 enlargeCenterPage: true,
//                 enlargeFactor: 0.2,
//                 onPageChanged: (index, reason) {},
//                 scrollDirection: Axis.horizontal,
//               )),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               margin: const EdgeInsets.only(top: 5, left: 5, right: 5),
//               child: CircleAvatar(
//                 radius: 2,
//                 backgroundColor: Colors.red.withOpacity(0.2),
//               ),
//             ),
//             Container(
//               margin: const EdgeInsets.only(top: 5),
//               width: 18,
//               height: 4,
//               child: AnimatedBuilder(
//                 animation: _animation,
//                 builder: (context, child) {
//                   return ProgressBar(
//                     current: _animation.value * 100,
//                     max: 100,
//                     color: ColorsConstant.appRed,
//                   );
//                 },
//               ),
//             ),
//             Container(
//               margin: const EdgeInsets.only(top: 5, left: 5, right: 5),
//               child: CircleAvatar(
//                 radius: 2,
//                 backgroundColor: Colors.red.withOpacity(0.2),
//               ),
//             ),
//           ],
//         ),
//
//       ],
//     );
//   }
// }
// class item_slider_ads extends StatelessWidget {
//   final Color containerColor;
//   // final String imageAsset;
//   final String titleText;
//   final Widget widgetSlider;
//
//   const item_slider_ads({
//     Key? key,
//     required this.containerColor,
//     // required this.imageAsset,
//     required this.titleText, required this.widgetSlider,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Padding(
//           padding: const EdgeInsets.all(5),
//           child: Container(
//             width: MediaQuery.of(context).size.width,
//             height: 125,
//             decoration: BoxDecoration(
//               color: containerColor,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Container(
//                   margin: const EdgeInsets.only(left: 36, right: 36, top: 10),
//                   child: Text(
//                     titleText,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       height: 1.4,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   alignment: Alignment.topCenter,
//                   margin: const EdgeInsets.only(left: 45, right: 45, top: 10),
//                   height: 30,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     boxShadow: [
//                       BoxShadow(
//                         offset: const Offset(0, 3.9),
//                         blurRadius: 13.7,
//                         color: Colors.green.withOpacity(0.7),
//                       ),
//                     ],
//                     borderRadius: BorderRadius.circular(28),
//                     color: Colors.green,
//                   ),
//                   child: const Text(
//                     "تسوق الان",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         widgetSlider
//       ],
//     );
//   }
// }
// class ProgressBar extends StatelessWidget {
//   final double max;
//   final double current;
//   final Color color;
//
//   const ProgressBar(
//       {Key? key,
//         required this.max,
//         required this.current,
//         this.color = Colors.red})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (_, boxConstraints) {
//         var x = boxConstraints.maxWidth;
//         var percent = (current / max) * x;
//         return Row(
//           children: [
//             Stack(
//               children: [
//                 Container(
//                   width: x,
//                   height: 7,
//                   decoration: BoxDecoration(
//                     color:   ColorsConstant.appRed.withOpacity(0.3),
//                     borderRadius: BorderRadius.circular(35),
//                   ),
//                 ),
//                 AnimatedContainer(
//                   duration: const Duration(milliseconds: 500),
//                   width: percent,
//                   height: 7,
//                   decoration: BoxDecoration(
//                     color: color,
//                     borderRadius: BorderRadius.circular(35),
//                   ),
//                 ),
//               ],
//             )
//           ],
//         );
//       },
//     );
//   }
// }