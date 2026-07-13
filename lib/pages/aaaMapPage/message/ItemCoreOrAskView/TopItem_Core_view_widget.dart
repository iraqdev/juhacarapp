import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/FunServices/callphone.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class TopItemCoreViewWidget extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final String token;
  final UserApp userAppMain;
  final String userID;
  const TopItemCoreViewWidget({
    Key? key,
    required this.gSpecialLocalDataProvider,
    required this.token,
    required this.userID,
    required this.coreMainModel,
    required this.userAppMain,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GCoreMainProvider>(
        builder: (context, gCoreMainProvider, child) {
      print('listCoreReactUserModel');
      print(gCoreMainProvider.listCoreReactUserModel.length);
      CoreReactUserModel coreReactUserModel =
          gCoreMainProvider.listCoreReactUserModel.firstWhere(
              (element) =>
                  element.User_id.toString() == userID.toString() &&
                  element.Core_id == coreMainModel.id.toString(),
              orElse: () => CoreReactUserModel.fromMap(
                  CoreReactUserModel.staticToJsonID()));

      if (gCoreMainProvider.isLoading == true) {
        return Center(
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
      return Container(
        // height:MediaQuery.of(context).size.height*0.25,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        decoration: BoxDecoration(
            color: ColorsConstant.whiteWithGray,
            borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        alignment: Alignment.centerRight,
                        child: Text(
                          gCoreMainProvider.coreMainModel.Title.toString(),
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (gCoreMainProvider.coreMainModel.JustReel == false)
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          alignment: Alignment.centerRight,
                          child: Text(
                            CentralGetCOREWithTypeFilter().getValueInfoForTitle(
                                context,
                                'core',
                                gCoreMainProvider.coreMainModel,
                                gSpecialLocalDataProvider),
                            textDirection: TextDirection.rtl,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: false,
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
                          CentralGetCOREWithTypeFilter().getDepartmentForTitle(
                                  context,
                                  gCoreMainProvider.coreMainModel,
                                  gSpecialLocalDataProvider) +
                              ' | ' +
                              CentralGetCOREWithTypeFilter()
                                  .getCategoriesForTitle(
                                      context,
                                      gCoreMainProvider.coreMainModel,
                                      gSpecialLocalDataProvider),
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              color: ColorsConstant.graniteGray,
                              fontSize: 16,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                      if (gCoreMainProvider.coreMainModel.JustReel == false)
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Text(
                                  'السعر : ',
                                  style: TextStyle(
                                    color: ColorsConstant.appRed,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                alignment: Alignment.centerRight,
                                child: Text(
                                  // gCoreMainProvider.coreMainModel.ShowPrice.toString() == 'private' ? 'السعر خاص' : gCoreMainProvider.coreMainModel.PriceVal.toString(),
                                  gCoreMainProvider.coreMainModel.PriceVal !=
                                              null &&
                                          gCoreMainProvider
                                                  .coreMainModel.PriceVal! >
                                              0
                                      ? gCoreMainProvider
                                                  .coreMainModel.ShowPrice
                                                  .toString() ==
                                              'private'
                                          ? 'السعر خاص'
                                          : '${gCoreMainProvider.coreMainModel.PriceVal != null ? gCoreMainProvider.coreMainModel.PriceVal! > 0 ? gCoreMainProvider.coreMainModel.PriceVal!.toInt().toString() : '' : ''}' +
                                              ' ' +
                                              '${gCoreMainProvider.coreMainModel.currencyType.toString()}'
                                      : 'السعر خاص',

                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                      color: ColorsConstant.appRed,
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Card(
                        color: Colors.transparent,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          //set border radius more than 50% of height and width to make circle
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            '${firebaseUploadPublicUrl(gCoreMainProvider.coreMainModel.ListMedia!.firstWhere((element) => element.ViewerType == 'Image', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString())}',
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              );
                            },
                            fit: BoxFit.cover,
                            errorBuilder: (context, exception, stackTrack) =>
                                Icon(
                              Icons.error,
                              size: 32,
                            ),
                            width: MediaQuery.of(context).size.width * 0.35,
                            height: MediaQuery.of(context).size.height * 0.14,
                            headers: {
                              'Content-Type': 'application/json; charset=UTF-8',
                              'x-auth-token': token.toString(),
                            },
                          ),
                        )),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => Vertical_Viewer_Media(
                                itsComeFromDetails: false,
                                coreMainModel: gCoreMainProvider.coreMainModel,
                                startIndex: 0),
                          ));
                        },
                        child: Container(
                          margin: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.zoom_out_map_sharp,
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            !checkOwner.checkOwnerByIDForCore(userAppMain, coreMainModel)
                ? Row(
                    children: [
                      //call
                      coreMainModel.Phone_Contact!.isNotEmpty
                          ? InkWell(
                              onTap: () async {
                                MyUsersApp_Provider userProviderTst =
                                    Provider.of<MyUsersApp_Provider>(context,
                                        listen: false);
                                if (userProviderTst.userApp.id
                                    .toString()
                                    .isEmpty) {
                                  navigateGeustUserToLoginOrCreateAccount(
                                      context);
                                } else {
                                  if (Platform.isAndroid) {
                                    bool granted = await PermissionHelper
                                        .requestCallPermission(context);
                                    if (granted) {
                                      makePhoneCall(coreMainModel.Phone_Contact
                                          .toString());
                                    } else {
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  PermissionAndroidPage()));
                                    }
                                  } else {
                                    makePhoneCall(
                                        coreMainModel.Phone_Contact.toString());
                                  }
                                }
                              },
                              child: Container(
                                  width:
                                      (MediaQuery.of(context).size.width / 2) -
                                          20, //* 0.35,
                                  height: 40,
                                  margin: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: ColorsConstant.appBlue,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'اتصال مباشر',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 8),
                                        child: SvgPicture.asset(
                                          ImageLinksConstant.phoneIcon,
                                          fit: BoxFit.fitHeight,
                                          height: 16,
                                          width: 16,
                                        ),
                                      ),
                                    ],
                                  )),
                            )
                          : SizedBox.shrink(),

                      //whatsapp
                      coreMainModel.Phone_Contact!.isNotEmpty
                          ? InkWell(
                              onTap: () async {
                                if (coreMainModel.AddEditMode == 2) {
                                  String title = coreMainModel.Title.toString();
                                  String description =
                                      coreMainModel.Title.toString();
                                  String mediaUrl = coreMainModel.ListMedia!
                                      .firstWhere(
                                          (element) =>
                                              element.ViewerType == 'Image',
                                          orElse: () => CoreMediaTable.fromMap(
                                              CoreMediaTable.staticToJsonID()))
                                      .MediaPath!
                                      .filename
                                      .toString();
                                  const typeMedia = "image";
                                  String phoneNumber =
                                      coreMainModel.Phone_Contact.toString();
                                  // Check if phoneNumber is not empty or null
                                  if (phoneNumber.isEmpty ||
                                      phoneNumber == "null") {
                                    // If there's no phone number, show a notification (for example, using a SnackBar)
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                'You don\'t have a number')));
                                  } else {
                                    // If phoneNumber exists, proceed to send the WhatsApp message
                                    sendWhatsAppMessage(phoneNumber, title,
                                        description, mediaUrl, typeMedia);
                                  }
                                }

                                // Share.share(
                                //     '${firebaseUploadPublicUrl(coreMainModel.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Image', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString())}'
                                // );
                                // if(Platform.isAndroid){
                                //   bool granted =await PermissionHelper.requestCallPermission(context);
                                //   if(granted){
                                //     makePhoneCall(  coreMainModel.Phone_Contact.toString());
                                //
                                //   }else{
                                //     Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
                                //   }
                                // }else{
                                //
                                //   makePhoneCall( coreMainModel.Phone_Contact.toString());
                                //
                                // }
                              },
                              child: Container(
                                  width:
                                      (MediaQuery.of(context).size.width / 2) -
                                          20, //* 0.35,
                                  height: 40,
                                  margin: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: ColorsConstant.appGreen,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'واتس اب',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 8),
                                        child: SvgPicture.asset(
                                          ImageLinksConstant.whatsappnew,
                                          color: Colors.white,
                                          fit: BoxFit.fitHeight,
                                          height: 16,
                                          width: 16,
                                        ),
                                      ),
                                    ],
                                  )),
                            )
                          : SizedBox.shrink(),
                    ],
                  )
                : SizedBox.shrink(),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   crossAxisAlignment: CrossAxisAlignment.center,
            //   children: [
            //     InkWell(
            //       onTap: (){
            //         //dot it
            //         if(coreReactUserModel.id.toString().isEmpty){
            //           gCoreMainProvider.ActionLikeUnLikeReact( context,gCoreMainProvider.coreMainModel.id.toString(),1,coreReactUserModel.id.toString(),userID);
            //         }else{
            //           gCoreMainProvider.ActionLikeUnLikeReact( context,gCoreMainProvider.coreMainModel.id.toString(),2,coreReactUserModel.id.toString(),userID);
            //         }
            //
            //
            //       },
            //       child:
            //           gCoreMainProvider.isLoadingReact
            //           ?
            //           Shimmer.fromColors(
            //         baseColor: Colors.grey[300]!,
            //         highlightColor: Colors.grey[100]!,
            //         child: Container(
            //           width: MediaQuery.of(context).size.width * 0.12,
            //           height: 40,
            //           margin: const EdgeInsets.all(5),
            //           decoration: BoxDecoration(
            //             border: Border.all(color: Colors.grey),
            //             borderRadius: BorderRadius.circular(10),
            //           ),
            //           child: Icon(
            //             CupertinoIcons.heart,
            //             color: Colors.grey,
            //             size: 30,
            //           ),
            //         ),
            //       )
            //           :
            //       Container(
            //         width: MediaQuery.of(context).size.width * 0.12,
            //         height: 40,
            //         margin: const EdgeInsets.all(5),
            //         decoration: BoxDecoration(
            //           border: Border.all(color:coreReactUserModel.Core_id.toString() !=  coreMainModel.id.toString()? Colors.grey:Colors.redAccent),
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //         child:   Icon(
            //           coreReactUserModel.Core_id.toString() !=  coreMainModel.id.toString()? CupertinoIcons.heart: CupertinoIcons.heart_fill,
            //           color:coreReactUserModel.Core_id.toString() !=  coreMainModel.id.toString()? Colors.grey:Colors.redAccent,
            //           size: 30,
            //         ),
            //       ),
            //     ),
            //     gCoreMainProvider.coreMainModel.Phone_Contact!.isNotEmpty?
            //     InkWell(
            //       onTap: ()async {
            //
            //         if(Platform.isAndroid){
            //           bool granted =await PermissionHelper.requestCallPermission(context);
            //           if(granted){
            //             makePhoneCall( gCoreMainProvider.coreMainModel.Phone_Contact.toString());
            //
            //           }else{
            //             Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
            //           }
            //         }else{
            //
            //           makePhoneCall( gCoreMainProvider.coreMainModel.Phone_Contact.toString());
            //
            //         }
            //
            //       },
            //       child: Container(
            //           width: MediaQuery.of(context).size.width * 0.35,
            //           height: 40,
            //           margin: const EdgeInsets.all(5),
            //           decoration: BoxDecoration(
            //             color: ColorsConstant.appGreen,
            //             borderRadius: BorderRadius.circular(10),
            //           ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(4),
            //             child: SvgPicture.asset(
            //               ImageLinksConstant.phoneIcon,
            //               fit: BoxFit.fitHeight,
            //               height: 16,
            //               width: 16,
            //             ),
            //           )),
            //     )
            //     :
            //     SizedBox.shrink()
            //     ,
            //
            //   ],
            // ),
            SizedBox(
              height: 10,
            )
          ],
        ),
      );
    });
  }
}
