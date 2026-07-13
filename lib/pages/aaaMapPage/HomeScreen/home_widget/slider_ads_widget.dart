import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

class SliderWithAds extends StatefulWidget {
  final String collectionName;
  const SliderWithAds({
    super.key,
    this.collectionName = 'banners',
  });

  @override
  _SliderWithAdsState createState() => _SliderWithAdsState();
}

class _SliderWithAdsState extends State<SliderWithAds>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  final  CarouselSliderController _carouselController = CarouselSliderController();
  Timer? _timer; // Declare the timer as a field
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  List<Map<String, dynamic>> _bannerDocs = [];

  Future<void> _loadBanners() async {
    final snap = await _db.collection(widget.collectionName).orderBy('Index').get();
    if (!mounted) return;
    setState(() {
      _bannerDocs = snap.docs.map((e) {
        final m = e.data();
        return <String, dynamic>{
          'imageUrl': (m['imageUrl'] ?? '').toString(),
          'index': m['Index'] ?? 0,
        };
      }).where((e) => (e['imageUrl'] ?? '').toString().trim().isNotEmpty).toList();
    });
  }
  mySliderAnimation() {
    _animation = Tween<double>(begin: 0.2, end: 1).animate(_animationController);
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      if (!mounted) {
        timer.cancel(); // Cancel the timer if the widget is no longer mounted
        return;
      }
      if (mounted) { // Check if the widget is still mounted before calling the controller
        _animation = Tween<double>(begin: 0.2, end: 1).animate(_animationController);
        _animationController.forward();
        await Future.delayed(const Duration(seconds: 2));

        if (!mounted) return;
        _animationController.animateBack(0.2, curve: Curves.decelerate);
        await Future.delayed(const Duration(milliseconds: 300));
        if (!mounted) return;
        _carouselController.nextPage();
      }
    });
  }
  // mySliderAnimation(){
  //   _animation =
  //       Tween<double>(begin: 0.2, end: 1).animate(_animationController);
  //   Timer.periodic(const Duration(seconds: 3), (timer) async {
  //     _animation =
  //         Tween<double>(begin: 0.2, end: 1).animate(_animationController);
  //     _animationController.forward();
  //     await Future.delayed(const Duration(seconds: 2));
  //
  //     _animationController.animateBack(0.2, curve: Curves.decelerate);
  //     await Future.delayed(const Duration(milliseconds: 300));
  //
  //     _carouselController.nextPage();
  //   });
  // }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );


    mySliderAnimation();
    _loadBanners();
  }

  @override
  void didUpdateWidget(covariant SliderWithAds oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.collectionName != widget.collectionName) {
      _loadBanners();
    }
  }


  @override
  void dispose() {
    _animationController.dispose();
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_bannerDocs.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 20),
          child: CarouselSlider(
              carouselController: _carouselController,
              items: _bannerDocs.map((banner) {
                final imagePath = (banner['imageUrl'] ?? '').toString();
                return Padding(
                  padding: const EdgeInsets.all(5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      firebaseUploadPublicUrl(imagePath),
                      fit: BoxFit.cover,
                      width: MediaQuery.of(context).size.width,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey.shade300,
                        child: const Center(
                          child: Icon(Icons.broken_image_outlined),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: 125,
                aspectRatio: 16 / 3,
                viewportFraction: 0.85,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: false,
                enlargeCenterPage: true,
                enlargeFactor: 0.2,
                onPageChanged: (index, reason) {},
                scrollDirection: Axis.horizontal,
              )),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 5, left: 5, right: 5),
              child: CircleAvatar(
                radius: 2,
                backgroundColor: Colors.red.withOpacity(0.2),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5),
              width: 18,
              height: 4,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return ProgressBar(
                    current: _animation.value * 100,
                    max: 100,
                    color: ColorsConstant.appRed,
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5, left: 5, right: 5),
              child: CircleAvatar(
                radius: 2,
                backgroundColor: Colors.red.withOpacity(0.2),
              ),
            ),
          ],
        ),
        
      ],
    );
  }
}
class item_slider_ads extends StatelessWidget {
  final Color containerColor;
  // final String imageAsset;
  final String titleText;
  final Widget widgetSlider;

  const item_slider_ads({
    Key? key,
    required this.containerColor,
    // required this.imageAsset,
    required this.titleText, required this.widgetSlider,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(5),
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: 125,
            decoration: BoxDecoration(
              color: containerColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 36, right: 36, top: 10),
                  child: Text(
                    titleText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      height: 1.4,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                // Container(
                //   alignment: Alignment.topCenter,
                //   margin: const EdgeInsets.only(left: 45, right: 45, top: 10),
                //   height: 30,
                //   width: 100,
                //   decoration: BoxDecoration(
                //     boxShadow: [
                //       BoxShadow(
                //         offset: const Offset(0, 3.9),
                //         blurRadius: 13.7,
                //         color: Colors.green.withOpacity(0.7),
                //       ),
                //     ],
                //     borderRadius: BorderRadius.circular(28),
                //     color: Colors.green,
                //   ),
                //   child: const Text(
                //     "تسوق الان",
                //     style: TextStyle(
                //       color: Colors.white,
                //       fontSize: 14,
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
        widgetSlider
      ],
    );
  }
}
class ProgressBar extends StatelessWidget {
  final double max;
  final double current;
  final Color color;

  const ProgressBar(
      {Key? key,
        required this.max,
        required this.current,
        this.color = Colors.red})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, boxConstraints) {
        var x = boxConstraints.maxWidth;
        var percent = (current / max) * x;
        return Row(
          children: [
            Stack(
              children: [
                Container(
                  width: x,
                  height: 7,
                  decoration: BoxDecoration(
                    color:   ColorsConstant.appRed.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: percent,
                  height: 7,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(35),
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }
}