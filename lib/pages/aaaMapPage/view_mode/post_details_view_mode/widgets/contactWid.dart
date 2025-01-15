
import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/callphone.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:intl/intl.dart' as intlF;
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/view_mode_post/widget/buttomTwoOptinButtonTOmessage.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
class ContactWid extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final  double? parentWidth  ;
  const ContactWid({Key? key, required this.coreMainModel, this.parentWidth }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    void _handleJuhaCarTap(String id) {
                          // Action for the first button
                    ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
                    // Navigator.pop(context); // Close the bottom sheet Example: Call your existing function
    }

    void _handleWhatsAppTap(CoreMainModel coreMainModel) {
                          if(coreMainModel.AddEditMode==2){
                      String title = coreMainModel.Title.toString();
                      String description = coreMainModel.Title.toString() ;
                      String mediaUrl = coreMainModel.ListMedia!.firstWhere(
                              (element) => element.ViewerType == 'Image',
                          orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())
                      ).MediaPath!.filename.toString() ;
                      const typeMedia = "image";
                      String phoneNumber = coreMainModel.Phone_Contact.toString();
                      // Check if phoneNumber is not empty or null
                      if (phoneNumber.isEmpty || phoneNumber == "null") {
                        // If there's no phone number, show a notification (for example, using a SnackBar)
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('You don\'t have a number'))
                        );
                      } else {
                        // If phoneNumber exists, proceed to send the WhatsApp message
                        sendWhatsAppMessage(phoneNumber, title,description,mediaUrl,typeMedia);

                      }
                    }
    }

    timeago.setLocaleMessages('ar', timeago.ArMessages());
    final  myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    return

    /*
    phonehand
redmessage
whatsappnew
     */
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
                              color: Colors.black.withOpacity(0.1),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
            }
            return


                  Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [


                          GestureDetector(
                            onTap: (){
              MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
              if(userProviderTst.userApp.id.toString().isEmpty){
                navigateGeustUserToLoginOrCreateAccount(context);
              }else {
                checkOwner.checkOwnerByIDForCore(
                    myUsersApp_Provider.userApp, coreMainModel) ?
                ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString())
                    :
                showBottomSheetTBH(context, coreMainModel,
                    _handleJuhaCarTap, // Pass the JuhaCar callback
                    _handleWhatsAppTap)
                ;
              }
                            },
                            child:
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.12,
                                height: 50,
                                // margin: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.2),
                                  border: Border.all(color:Colors.green),//coreReactUserModel.id.toString().isEmpty? Colors.green:
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: SvgPicture.asset(
                                    ImageLinksConstant.redmessage,
                                    color: Colors.green,
                                    // height: 32,
                                    // width: 32,

                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: ()async {


    MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
    if(userProviderTst.userApp.id.toString().isEmpty){
    navigateGeustUserToLoginOrCreateAccount(context);
    }else {
      if (Platform.isAndroid) {
        bool granted = await PermissionHelper.requestCallPermission(context);
        if (granted) {
          makePhoneCall(coreMainModel.Phone_Contact.toString());
        } else {
          Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => PermissionAndroidPage()));
        }
      } else {
        makePhoneCall(coreMainModel.Phone_Contact.toString());
      }
    }
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.12,
                                height: 50,
                                // margin: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.2),
                                  border: Border.all(color:Colors.blue),//coreReactUserModel.id.toString().isEmpty? Colors.blue:
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: SvgPicture.asset(
                                    ImageLinksConstant.phonehand,

                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Whatsapp btn
                          // InkWell(
                          //   onTap: () async {
                          //
                          //     if(gCoreMainProvider.coreMainModel.AddEditMode==2){
                          //       String title = gCoreMainProvider.coreMainModel.Title.toString();
                          //       String description = gCoreMainProvider.coreMainModel.Title.toString() ;
                          //       String mediaUrl = gCoreMainProvider.coreMainModel.ListMedia!.firstWhere(
                          //               (element) => element.ViewerType == 'Image',
                          //           orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())
                          //       ).MediaPath!.filename.toString() ;
                          //       const typeMedia = "image";
                          //       String phoneNumber = gCoreMainProvider.coreMainModel.Phone_Contact.toString();
                          //       // Check if phoneNumber is not empty or null
                          //       if (phoneNumber.isEmpty || phoneNumber == "null") {
                          //         // If there's no phone number, show a notification (for example, using a SnackBar)
                          //         ScaffoldMessenger.of(context).showSnackBar(
                          //             SnackBar(content: Text('You don\'t have a number'))
                          //         );
                          //       } else {
                          //         // If phoneNumber exists, proceed to send the WhatsApp message
                          //         sendWhatsAppMessage(phoneNumber, title,description,mediaUrl,typeMedia);
                          //
                          //       }
                          //     }
                          //
                          //
                          //   },
                          //   child: Padding(
                          //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          //     child: SvgPicture.asset(
                          //       ImageLinksConstant.whatsappnew,
                          //
                          //     ),
                          //   ),
                          // ),
                        ],
                      );

          }
      );
  }
}
