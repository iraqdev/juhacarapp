import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class SearchChatWidget extends StatelessWidget {
  const SearchChatWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, ),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child:   Container(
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
                hintText: 'البحث في المحادثات',
                hintStyle:   TextStyle(color: ColorsConstant.graniteGray2),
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