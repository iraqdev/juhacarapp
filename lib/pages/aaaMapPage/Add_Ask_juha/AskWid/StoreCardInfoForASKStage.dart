import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';


class StoreCardInfoForASKWid extends StatelessWidget {
  final StoresModel storesModel;
  const StoreCardInfoForASKWid({Key? key, required this.storesModel}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider myUsersApp_Provider =
    Provider.of<MyUsersApp_Provider>(context, listen: false);
    return Column(
      children: [
        // Container(
        //   margin: const EdgeInsets.only(left: 15,right: 15,top: 10),
        //   alignment: Alignment.centerRight,
        //   child: Text(
        //     "صاحب الاعلان",
        //     textDirection: TextDirection.rtl,
        //     style: TextStyle(
        //         height: 1.0,
        //         color: ColorsConstant.eerieBlack,
        //         fontSize: 20,
        //         fontWeight: FontWeight.w500),
        //   ),
        // ),
        Container(
          height:108 ,
          width: double.infinity,
          margin: const EdgeInsets.all(15),
          decoration: BoxDecoration(
              color: ColorsConstant.whiteWithGray,
              borderRadius: BorderRadius.circular(10)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end
                    ,children: [
                    Text(
                      storesModel.TitleStore.toString(),
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          height: 1.0,

                          color: ColorsConstant.eerieBlack,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),


                  ],),
                  const SizedBox(width: 10,),
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    backgroundImage:Image.network(
                      //userApp.urlImageAvatar!.filename.toString()
                      // '$imageload${"thumbnail"+storeModel.StroeLogoImg!.filename.toString()}',
                      '$imageload${'thumbnail'}${ storesModel.StroeLogoImg!.filename.toString()}',
                      loadingBuilder:
                          (BuildContext context,
                          Widget child,
                          ImageChunkEvent?
                          loadingProgress) {
                        if (loadingProgress ==
                            null) {
                          return child;
                        }
                        return Center(
                          child:
                          CircularProgressIndicator(
                            value: loadingProgress
                                .expectedTotalBytes !=  null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      // fit: BoxFit.contain,
                      errorBuilder: (context,
                          exception,
                          stackTrack) =>
                          Icon(
                            Icons.error,
                            size: 32,
                          ),
                      // height: 114,
                      // width: 114,
                      // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                      headers: {
                        'Content-Type':
                        'application/json; charset=UTF-8',
                        'x-auth-token':
                        myUsersApp_Provider
                            .userApp.token
                            .toString(),
                      },
                    ).image,
                    radius: 40,
                  ),
                  const SizedBox(width: 10,),
                ],
              ),

              // Container(
              //
              //   height: 44,
              //   margin: const EdgeInsets.all(5),
              //   decoration: BoxDecoration(
              //     color: ColorsConstant.blue,
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     children: [
              //       const Text(
              //         "متابعة",
              //         style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             color: Colors.white,
              //             fontSize: 20),
              //       ),
              //       Padding(
              //         padding: const EdgeInsets.all(4),
              //         child: SvgPicture.asset(
              //           ImageLinksConstant.userAddIcon,
              //           fit: BoxFit.fitHeight,
              //           height: 24,
              //           width: 24,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],

          ),
        )
      ],
    );
  }
}