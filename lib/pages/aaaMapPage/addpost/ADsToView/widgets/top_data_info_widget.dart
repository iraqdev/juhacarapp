import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class TopDataInfo extends StatelessWidget {
  final CoreMainModel coreMainModel;
  const TopDataInfo({Key? key, required this.coreMainModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                alignment: Alignment.centerRight,
                child: Text(
                  coreMainModel.ShowPrice.toString() == 'private'
                      ? 'السعر خاص'
                      : coreMainModel.PriceVal.toString(),
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      color: ColorsConstant.appRed,
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      coreMainModel.Governorate.toString(),
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          color: ColorsConstant.graniteGray,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Icon(
                    Icons.location_on_rounded,
                    color: Colors.blueAccent,
                  )
                ],
              )
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, bottom: 15),
          alignment: Alignment.centerRight,
          child: Text(
            coreMainModel.Title.toString(),
            textDirection: TextDirection.rtl,
            style: TextStyle(
                height: 1.0,
                color: ColorsConstant.eerieBlack,
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Container(
            //   width: MediaQuery.of(context).size.width * 0.12,
            //   height: 40,
            //   margin: const EdgeInsets.all(5),
            //   decoration: BoxDecoration(
            //     border: Border.all(color: Colors.grey),
            //     borderRadius: BorderRadius.circular(10),
            //   ),
            //   child: const Icon(
            //     CupertinoIcons.heart,
            //     color: Colors.grey,
            //     size: 30,
            //   ),
            // ),
            // Container(
            //   width: MediaQuery.of(context).size.width * 0.35,
            //   height: 40,
            //   margin: const EdgeInsets.all(5),
            //   decoration: BoxDecoration(
            //     color: ColorsConstant.graniteGray,
            //     borderRadius: BorderRadius.circular(10),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     crossAxisAlignment: CrossAxisAlignment.center,
            //     children: [
            //       const Text(
            //         "مراسلة",
            //         style: TextStyle(
            //             fontWeight: FontWeight.w600,
            //             color: Colors.white,
            //             fontSize: 15),
            //       ),
            //       Padding(
            //         padding: const EdgeInsets.all(4),
            //         child: SvgPicture.asset(
            //           ImageLinksConstant.messageIcon,
            //           fit: BoxFit.fitHeight,
            //           height: 20,
            //           width: 20,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            Container(
                width: MediaQuery.of(context).size.width * 0.50,
                height: 40,
                margin: const EdgeInsets.all(5),
                // decoration: BoxDecoration(
                //   color: ColorsConstant.blue,
                //   borderRadius: BorderRadius.circular(10),
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Text(
                        coreMainModel.Phone_Contact.toString(),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 14),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: SvgPicture.asset(
                        ImageLinksConstant.phoneIcon,
                        color: Colors.black,
                        fit: BoxFit.fitHeight,
                        height: 16,
                        width: 16,
                      ),
                    )
                  ],
                )),
          ],
        ),
      ],
    );
  }
}
