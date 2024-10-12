import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';


class FilterAppBar extends StatelessWidget {
  const FilterAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 0),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: ColorsConstant.graniteGray,
                    size: 30,
                  )),
              Expanded(
                child: Container(
                  height: 36,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: ColorsConstant.graniteGray2, width: 0.5),
                    borderRadius: BorderRadius.circular(70),
                    color: Colors.white,
                  ),
                  child: TextFormField(
                    autofocus: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'ما الذي تبحث عنه ؟',
                      hintStyle: TextStyle(color: ColorsConstant.graniteGray2),
                      contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      prefixIcon: Container(
                        padding: const EdgeInsets.all(8),
                        child: SvgPicture.asset(ImageLinksConstant.search,
                            fit: BoxFit.fitHeight),
                      ),
                      suffixIcon: Container(
                        padding: const EdgeInsets.all(4),
                        child: SvgPicture.asset(ImageLinksConstant.microphone,
                            fit: BoxFit.fitHeight),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 10, left: 10),
                child: SvgPicture.asset(
                  ImageLinksConstant.settingSlidersIcon,
                  width: 24,
                  fit: BoxFit.fitHeight,
                ),
              ),
            ],
          )),
    );
  }
}