import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/provider/markets/markets_provider.dart';
import 'package:provider/provider.dart';

import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';

class markets_screenback extends StatefulWidget {
  const markets_screenback({Key? key}) : super(key: key);

  @override
  State<markets_screenback> createState() => _MarketsScreenState();
}

class _MarketsScreenState extends State<markets_screenback> {
  bool isKeyboardOpen = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    var keyboardVisibilityController = KeyboardVisibilityController();
    // Query

    // Subscribe
    keyboardVisibilityController.onChange.listen((bool visible) {
      setState(() {
        isKeyboardOpen = visible;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: ColorsConstant.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorsConstant.background,
        elevation: 0.5,
        actions: [
          const Text(
            "المتاجر",
            style: TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),
      body:const SingleChildScrollView(
        child: Column(
          children: [
            SearchMarketsWidget(),
            FeaturedStores(),
            MarketsTabBar(),
            ItemGroupListView(),

          ],
        ),
      )
    );
  }
}

class SearchMarketsWidget extends StatelessWidget {
  const SearchMarketsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            height: 44,
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              border:
                  Border.all(color: ColorsConstant.graniteGray2, width: 0.5),
              borderRadius: BorderRadius.circular(70),
              color: Colors.white,
            ),
            child: TextFormField(
              decoration: InputDecoration(
                enabled: true,
                border: InputBorder.none,
                hintText: 'البحث في المتجر',
                hintStyle: TextStyle(color: ColorsConstant.graniteGray2),
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                prefixIcon: Container(
                  padding: const EdgeInsets.all(10),
                  child: SvgPicture.asset(ImageLinksConstant.search,
                      fit: BoxFit.fitHeight),
                ),
                suffixIcon: Container(
                  padding: const EdgeInsets.all(5),
                  child: SvgPicture.asset(ImageLinksConstant.microphone,
                      fit: BoxFit.fitHeight),
                ),
              ),
            ),
          )),
    );
  }
}

class FeaturedStores extends StatelessWidget {
  const FeaturedStores({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                alignment: Alignment.center,
                width: 60,
                height: 28,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: const Color(0xFFFCBF49).withOpacity(0.25)),
                child: const Text(
                  "766",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                      color: Color(0xFFFCBF49)),
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              const Text(
                "المتاجر المميزة",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
            height: 236,
            child: ListView.builder(
              reverse: true,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  height: 195,
                  width: 175,
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: ColorsConstant.graniteGray4, width: 1.2),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(8),
                            topLeft: Radius.circular(8)),
                        child: Image.network(
                            'https://www.topgear.com/sites/default/files/2022/07/6_0.jpg'),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.centerRight,
                        child: const Text(
                          "معارض الكرار",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.centerRight,
                        child: const Text(
                          " 190K عضو",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              height: 1.6,
                              color: Colors.grey),
                        ),
                      ),
                      Container(
                        height: 36,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: ColorsConstant.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "انضمام",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              height: 1.6,
                              color: Colors.white),
                        ),
                      )
                    ],
                  ),
                );
              },
            )),
      ],
    );
  }
}

class MarketsTabBar extends StatelessWidget {
  const MarketsTabBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MarketsProvider>(
      builder: (context, marketsProvider, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabBarMarkets(isForYou: true);
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.isForYou == true)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "مقترحة لك",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.isForYou == true)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                marketsProvider.changeTabBarMarkets(isForYou: false);
              },
              child: Container(
                height: 36,
                width: 100,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: (marketsProvider.isForYou == false)
                      ? ColorsConstant.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "كل المتاجر",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 1.6,
                      color: (marketsProvider.isForYou == false)
                          ? ColorsConstant.blue
                          : ColorsConstant.graniteGray),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}
class ItemGroupListView extends StatelessWidget {
  const ItemGroupListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   ListView.builder(
      shrinkWrap: true,
      itemCount: 20,
      physics: const NeverScrollableScrollPhysics(),

      itemBuilder: (context, index) {
        return Container(
          height: 160,
          margin: const EdgeInsets.only(left: 10,right: 10,top: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.clear),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.04,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RatingBar.builder(
                            initialRating: 4.5,
                            minRating: 1,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemSize: 20,
                            itemPadding: const EdgeInsets.symmetric(
                                horizontal: 1.0),
                            unratedColor: ColorsConstant.graniteGray3,
                            ignoreGestures: true,
                            itemBuilder: (context, _) => Icon(
                              Icons.star,
                              color: ColorsConstant.yellow,
                            ),
                            onRatingUpdate: (rating) {},
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            "(234)",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: ColorsConstant.graniteGray2,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "اوتو كارز Auto cars",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text("كربلاء . الاعلانات (200)"),
                      Text("الأعضاء (1.060)"),
                    ],
                  ),
                  Container(
                    height: 80,
                    width: 80,

                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.network(
                      'https://carwow-uk-wp-3.imgix.net/18015-MC20BluInfinito-scaled-e1666008987698.jpg',
                      height: 80,
                      width: 80,
                    ),
                  )
                ],
              ),
              Container(
                height: 40,
                alignment: Alignment.center,
                width: double.infinity,
                margin: EdgeInsets.only(right: MediaQuery.of(context).size.width*0.246,top: 10,bottom: 5),
                decoration: BoxDecoration(
                  color: ColorsConstant.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('انضمام',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize:16 ),),
              ),
              const Divider(thickness: 1),
            ],
          ),
        );
      },
    );
  }
}
