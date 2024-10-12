
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/callphone.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:intl/intl.dart' as intlF;
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
class ContactWid extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final  double parentWidth  ;
  const ContactWid({Key? key, required this.coreMainModel, required this.parentWidth}) : super(key: key);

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


                  Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [


                          GestureDetector(
                            onTap: (){
                              ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
                            },
                            child: Container(
                              width: parentWidth* 0.12,
                              height: 40,
                              margin: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: ColorsConstant.appBlue2,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: SvgPicture.asset(
                                  ImageLinksConstant.messageIcon,
                                  fit: BoxFit.fitHeight,
                                  height: 20,
                                  width: 20,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: (){
                              makePhoneCall(gCoreMainProvider.coreMainModel.Phone_Contact.toString());
                            },
                            child: Container(
                                width: parentWidth* 0.12,
                                height: 40,
                                margin: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: ColorsConstant.appRed,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: SvgPicture.asset(
                                    ImageLinksConstant.phoneIcon,
                                    fit: BoxFit.fitHeight,
                                    height: 16,
                                    width: 16,
                                  ),
                                )),
                          ),
                          // Whatsapp btn
                          InkWell(
                            onTap: () async {

                              if(gCoreMainProvider.coreMainModel.AddEditMode==2){
                                String title = gCoreMainProvider.coreMainModel.Title.toString();
                                String description = gCoreMainProvider.coreMainModel.Title.toString() ;
                                String mediaUrl = gCoreMainProvider.coreMainModel.ListMedia!.firstWhere(
                                        (element) => element.ViewerType == 'Image',
                                    orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())
                                ).MediaPath!.filename.toString() ;
                                const typeMedia = "image";
                                String phoneNumber = gCoreMainProvider.coreMainModel.Phone_Contact.toString();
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


                            },
                            child:
                            Container(
                                width: parentWidth* 0.12,
                                height: 40,
                                margin: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: ColorsConstant.appGreen,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(0),
                                  child:Image.asset( 'assets/images/w3.png', fit: BoxFit.scaleDown)
                                )),
                            // SizedBox(
                            //   width: parentWidth* 0.12,
                            //   height: 40,
                            //   child: Image.asset( 'assets/images/w3.png', fit: BoxFit.cover),
                            // ),
                          ),
                        ],
                      );

          }
      );
  }
}
