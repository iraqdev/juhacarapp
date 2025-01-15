
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/callphone.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:intl/intl.dart' as intlF;
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timeago/timeago.dart' as timeago;
class Likewidget extends StatelessWidget {
  final CoreMainModel coreMainModel;
  const Likewidget({Key? key, required this.coreMainModel}) : super(key: key);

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
            CoreReactUserModel coreReactUserModel = gCoreMainProvider.listCoreReactUserModel.firstWhere((element) => element.User_id.toString()==myUsersApp_Provider.userApp.id.toString().toString() && element.Core_id==coreMainModel.id.toString(),orElse: () => CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID()));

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

                  InkWell(
                    onTap: (){
              MyUsersApp_Provider userProviderTst = Provider.of<MyUsersApp_Provider>(context, listen: false);
              if(userProviderTst.userApp.id.toString().isEmpty){
                navigateGeustUserToLoginOrCreateAccount(context);
              }else {
                print(coreReactUserModel.id.toString());
                if (coreReactUserModel.id
                    .toString()
                    .isEmpty) {
                  gCoreMainProvider.ActionLikeUnLikeReact(
                      context, coreMainModel.id.toString(), 1,
                      coreReactUserModel.id.toString(),
                      myUsersApp_Provider.userApp.id.toString());
                } else {
                  gCoreMainProvider.ActionLikeUnLikeReact(
                      context, coreMainModel.id.toString(), 2,
                      coreReactUserModel.id.toString(),
                      myUsersApp_Provider.userApp.id.toString());
                }
              }
                    },
                    child:
                    gCoreMainProvider.isLoadingReact
                        ?
                    Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.12,
                        height: 50,
                        margin: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          CupertinoIcons.heart,
                          color: Colors.grey,
                          size: 30,
                        ),
                      ),
                    )
                        :
                    Container(
                      width: MediaQuery.of(context).size.width * 0.12,
                      height: 50,
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.2),
                        border: Border.all(color:coreReactUserModel.Core_id.toString() != coreMainModel.id.toString()? Colors.white:Colors.redAccent),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child:   Icon(
                        coreReactUserModel.Core_id.toString() != coreMainModel.id.toString()? CupertinoIcons.heart: CupertinoIcons.heart_fill,
                        color:coreReactUserModel.Core_id.toString() != coreMainModel.id.toString()? Colors.white:Colors.redAccent,
                        size: 30,
                      ),
                    ),
                  ),

                ],
              );

          }
      );
  }
}
