import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';




class GridViewItem extends StatelessWidget {
  const GridViewItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: GridView.builder(
      padding: const EdgeInsets.only(top: 10, left: 5, right: 5),
      shrinkWrap: true,
      itemCount: 100,
      itemBuilder: (context, index) => const ItemTile(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 320,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8),
    ));
  }
}

class ItemTile extends StatelessWidget {
  const ItemTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 338,
      width: 208,
      decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
          borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Card(
                  color: Colors.transparent,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    //set border radius more than 50% of height and width to make circle
                  ),
                  margin: const EdgeInsets.only(top: 10, left: 8, right: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      'https://imgd.aeplcdn.com/0x0/cw/ec/39232/Porsche-992-911-Exterior-154388.jpg?wm=0',
                      fit: BoxFit.fitHeight,
                      width: 183.73,
                      height: 120,
                    ),
                  )),
             Positioned(bottom: 5,left: 15,child: Row(children: [
               Container(
                   width: 46,
                   height: 24,

                   alignment: Alignment.center,
                   decoration: BoxDecoration(color: ColorsConstant.appBlue,borderRadius: BorderRadius.circular(4)),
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
                       const Text("20",style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold),),
                     ],
                   )),
               const SizedBox(width: 5,),
               Container(
                   width: 26,
                   height: 24,

                   alignment: Alignment.center,
                   decoration: BoxDecoration(color: ColorsConstant.appBlue,borderRadius: BorderRadius.circular(4)),
                   child:      Padding(
                     padding: const EdgeInsets.all(2),
                     child: SvgPicture.asset(
                       ImageLinksConstant.videoRecIcon,
                       fit: BoxFit.fitHeight,
                       height: 14,
                       width: 14,
                     ),
                   ),),
             ],),)
            ],
          ),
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
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerRight,
            child: Text(
              "2.600.000",
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  color: ColorsConstant.appRed,
                  fontSize: 26,
                  fontWeight: FontWeight.normal),
            ),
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
                width: MediaQuery.of(context).size.width * 0.12,
                height: 40,
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: ColorsConstant.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    ImageLinksConstant.messageIcon,
                    fit: BoxFit.fitHeight,
                    height: 10,
                    width: 10,
                  ),
                ),
              ),
              Container(
                  width: MediaQuery.of(context).size.width * 0.12,
                  height: 40,
                  margin: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: ColorsConstant.appGreen,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: SvgPicture.asset(
                      ImageLinksConstant.phoneIcon,
                      fit: BoxFit.fitHeight,
                      height: 10,
                      width: 10,
                    ),
                  )),
            ],
          )
        ],
      ),
    );
  }
}
