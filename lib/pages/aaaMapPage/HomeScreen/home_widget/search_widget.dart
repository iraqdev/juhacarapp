import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/pages/aaaMapPage/search/search_screen.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class SearchBarJuha extends StatelessWidget {
  const SearchBarJuha({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      child: Directionality(
          textDirection: TextDirection.rtl,
          child:
          Row(
            children: [
              Expanded(
                child:GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const SearchScreen()));
                  },
                  child:  Container(
                    height: 44,
                    decoration: BoxDecoration(
                      border:
                      Border.all(color: ColorsConstant.graniteGray2, width: 0.5),
                      borderRadius: BorderRadius.circular(70),
                      color: Colors.white,
                    ),
                    child: TextFormField(
                      decoration: InputDecoration(
                        enabled: false,
                        border: InputBorder.none,
                        hintText: 'ما الذي تبحث عنه ؟',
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
                  ),
                )
              ),
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 10),
                    child: SvgPicture.asset(
                      ImageLinksConstant.iraqFlag,
                      width: 30,
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: ColorsConstant.graniteGray,
                    size: 20,
                  )
                ],
              ),
            ],
          )),
    );
  }
}