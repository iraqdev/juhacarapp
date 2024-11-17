import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/callphone.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemWithListConversations/ItemWithListConversationsPage.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:intl/intl.dart' as intlF;
import 'package:timeago/timeago.dart' as timeago;

import 'contactWid.dart';
import 'descriptionText_widget.dart';

class TopDataInfo extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final  double parentWidth  ;
  const TopDataInfo({Key? key, required this.coreMainModel, required this.parentWidth}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    timeago.setLocaleMessages('ar', timeago.ArMessages());
   final  myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    return

      Consumer<GCoreMainProvider>(
          builder: (context, gCoreMainProvider, child)
          {
            print('listCoreReactUserModel');
            print(gCoreMainProvider.listCoreReactUserModel.length);
            CoreReactUserModel coreReactUserModel = gCoreMainProvider.listCoreReactUserModel.firstWhere((element) => element.User_id.toString()==myUsersApp_Provider.userApp.id.toString().toString() && element.Core_id==gCoreMainProvider.coreMainModel.id.toString(),orElse: () => CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID()));

            if(gCoreMainProvider.isLoading==true){
              return
                Center(
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey.withOpacity(0.5),
                    highlightColor: Colors.white.withOpacity(0.7),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.21,
                      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
            }
          return

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              alignment: Alignment.centerRight,
                              child: Text(
                                gCoreMainProvider.coreMainModel.PriceVal != null && gCoreMainProvider.coreMainModel.PriceVal!>0?
                                coreMainModel.ShowPrice.toString() == 'private' ? 'السعر خاص' : '${coreMainModel.PriceVal != null ?coreMainModel.PriceVal!>0? coreMainModel.PriceVal!.toInt().toString():'':''}'+' '+'${coreMainModel.currencyType.toString()}'
                                    :
                                'السعر خاص'
                                ,
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                    color: ColorsConstant.appRed,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      // alignment: Alignment.centerRight,
                                      child: Text(
                                        coreMainModel.Governorate.toString(),
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                            color: ColorsConstant.graniteGray,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 10,),
                                    const Icon(
                                      Icons.location_on_rounded,
                                      color: Colors.blueAccent,
                                      size: 14,
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      // alignment: Alignment.centerRight,
                                      child: Text(
                                          // intlF.DateFormat.yMMMd().add_jm().format(coreMainModel.DateCreated!),
                                        timeago.format( coreMainModel.DateCreated!, locale: 'ar'),
                                        textDirection: TextDirection.rtl,
                                        style: TextStyle(
                                            color: ColorsConstant.graniteGray,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(width: 10,),
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.blueAccent,
                                      size: 14,
                                    )
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0,right:16,top:16 ),
                        child: Container(
                          // margin: const EdgeInsets.only(left: 20,right: 20,bottom: 15),
                          alignment: Alignment.centerRight,
                          child: Text(
                            coreMainModel.Title.toString(),
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                                height: 1.0,
                                color: ColorsConstant.eerieBlack,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      coreMainModel.Description.toString().trim().isEmpty
                          ? SizedBox.shrink()
                          : DescriptionText(
                        coreMainModel: coreMainModel,
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.only(left: 8.0,bottom: 8),
                      //   child: ContactWid(parentWidth:parentWidth,coreMainModel: coreMainModel,),
                      // ),

                    ],
              );
        }
      );
  }
}