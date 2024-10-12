import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

//
//
// class SmallListViewItem extends StatelessWidget {
//   const SmallListViewItem({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//         child: ListView.builder(
//           padding: EdgeInsets.zero,
//           itemBuilder: (context, index) => const ItemTile(),
//         ));
//   }
// }
class ItemTile extends StatelessWidget {
  const ItemTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:MediaQuery.of(context).size.height*0.23,
      width: 208,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 18),
      decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
          borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Row(
            children: [
              Expanded(child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.centerRight,
                    child: const Text(
                      "سيارة بورش للبيع",
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.centerRight,
                    child: Text(
                      "2021, 4 سلندر, كلين",
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          color: ColorsConstant.graniteGray,
                          fontSize: 16,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.centerRight,
                    child: Text(
                      "سيارات للبيع",
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          color: ColorsConstant.graniteGray,
                          fontSize: 16,
                          fontWeight: FontWeight.normal),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        alignment: Alignment.centerRight,
                        child: Text(
                          "2.600.000",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              color: ColorsConstant.appRed,
                              fontSize: 24,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 26,
                            height: 24,
                            margin: const EdgeInsets.all(2),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: ColorsConstant.appBlue,
                                borderRadius: BorderRadius.circular(4)),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: SvgPicture.asset(
                                ImageLinksConstant.videoRecIcon,
                                fit: BoxFit.fitHeight,
                                height: 14,
                                width: 14,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Container(
                              width: 42,
                              height: 24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: ColorsConstant.appBlue,
                                  borderRadius: BorderRadius.circular(4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: SvgPicture.asset(
                                      ImageLinksConstant.imagesIcon,
                                      fit: BoxFit.fitHeight,
                                      height: 16,
                                      width: 16,
                                    ),
                                  ),
                                  const Text(
                                    "20",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )),

                        ],
                      ),
                    ],
                  ),
                ],
              ),),
              Card(
                  color: Colors.transparent,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    //set border radius more than 50% of height and width to make circle
                  ),
                  child: ClipRRect(
                    borderRadius:BorderRadius.circular(10),
                    child: Image.network(
                      'https://imgd.aeplcdn.com/0x0/cw/ec/39232/Porsche-992-911-Exterior-154388.jpg?wm=0',
                      fit: BoxFit.cover,
                      width: MediaQuery.of(context).size.width*0.35,
                      height: MediaQuery.of(context).size.height*0.14,
                    ),
                  )),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.12,
                height: 40,
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  CupertinoIcons.heart,
                  color: Colors.grey,
                  size: 30,
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width * 0.35,
                height: 40,
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: ColorsConstant.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("مراسلة",style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white,fontSize: 15),),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: SvgPicture.asset(
                        ImageLinksConstant.messageIcon,
                        fit: BoxFit.fitHeight,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                  width: MediaQuery.of(context).size.width * 0.35,
                  height: 40,
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: ColorsConstant.appGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text("0780000000",style: TextStyle(fontWeight: FontWeight.w600,color: Colors.white,fontSize: 15),),

                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: SvgPicture.asset(
                          ImageLinksConstant.phoneIcon,
                          fit: BoxFit.fitHeight,
                          height: 16,
                          width: 16,
                        ),
                      )
                    ],
                  )),
            ],
          )
        ],
      ),
    );
  }
}

