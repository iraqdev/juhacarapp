
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/AllViewResultFromSearch.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
class MainCoreManagement extends StatelessWidget {
  const MainCoreManagement({super.key});


  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider myUsersApp_Provider =   Provider.of<MyUsersApp_Provider>(context, listen: false);
    return Consumer<GRefreshWidget_provider>(
        builder: (context, dataB, child)
        {
        return Container(
            height: MediaQuery.of(context).size.height-100,
            width: MediaQuery.of(context).size.width-300,
            child: Row(
              children: [
                SizedBox(
                    width:  (MediaQuery.of(context).size.width-300)/2,
                    child: Consumer<GeneralProvider_provider>(
                        builder: (context,providerG,child) {
                          print(providerG.coreMainModel.id.toString());
                          return Stack(
                            children: [

                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: PostDetailsScreen(
                                  // key: ValueKey(providerG.coreMainModel.id),
                                  key: ValueKey(providerG.coreMainModel.DateUpdate!.millisecondsSinceEpoch.toString()),
                                  CoreId: providerG.coreMainModel.id.toString(),),
                              ),
                              //like + pending
                              Positioned(
                                top: (((MediaQuery.of(context).size.width-300)/2)/6)-20,
                                left: 10,
                                right: 10,
                                child:

                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Container(
                                    // width: 180,
                                    height: 50,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(9),
                                        color: Colors.black.withOpacity(0.4)),
                                    child:
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [

                                        //Accept btn
                                        Padding(
                                          padding:
                                          const EdgeInsets.symmetric(horizontal: 15),
                                          child:
                                          dataB.isLoading
                                              ?
                                          Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 27,
                                              width: 27,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(9),
                                                  color: Colors.black.withOpacity(0.4)),
                                            ),
                                          )
                                              :
                                          InkWell(
                                            onTap: () async {

                                              ////if(_myLReelsInCoreMainModel[index].ActionBackOffice.toString()=='accept') return;
                                              dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'accept','accept', providerG.coreMainModel);
                                            },
                                            child:
                                            SizedBox(
                                              height: 27,
                                              width: 27,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant.LikeGreenIcon,
                                                  fit: BoxFit.fitWidth),
                                            ),
                                          ),
                                        ),


                                        // pending btn
                                        Padding(
                                          padding:
                                          const EdgeInsets.symmetric(horizontal: 15),
                                          child:
                                          dataB.isLoading
                                              ?
                                          Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 27,
                                              width: 27,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(9),
                                                  color: Colors.black.withOpacity(0.4)),
                                            ),
                                          )
                                              :
                                          InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'accept'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              ////if(_myLReelsInCoreMainModel[index].ActionBackOffice.toString()=='pending') return;
                                              dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'pending','pending', providerG.coreMainModel);
                                            },
                                            child: SizedBox(
                                              height: 27,
                                              width: 27,
                                              child: Icon(Icons.ac_unit_outlined,color: Colors.white,),
                                            ),
                                          ),
                                        ),







                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              //Dislike
                              Positioned(
                                top: (((MediaQuery.of(context).size.width-300)/2)/4),
                                left: 10,
                                right: 10,
                                child:
                                Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: Container(
                                        // width: 180,
                                        height:  50,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9),
                                            color: Colors.black.withOpacity(0.4)),
                                        child:
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            Padding(
                                                padding:
                                                const EdgeInsets.symmetric(horizontal: 15),
                                                child:Text('المنشور لا يتناسب مع خصوصية التطبيق',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)
                                            ),
                                            //Reject btn
                                            Padding(
                                              padding:
                                              const EdgeInsets.symmetric(horizontal: 15),
                                              child:
                                              dataB.isLoading
                                                  ?
                                              Shimmer.fromColors(
                                                baseColor: Colors.grey[300]!,
                                                highlightColor: Colors.grey[100]!,
                                                child: Container(
                                                  height: 27,
                                                  width: 27,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(9),
                                                      color: Colors.black.withOpacity(0.4)),

                                                ),
                                              )
                                                  :
                                              InkWell(
                                                onTap: () async {
                                                  // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                                  // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                                  //if(_myLReelsInCoreMainModel[index].ActionBackOffice.toString()=='reject') return;
                                                  dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'reject','المنشور لا يتناسب مع خصوصية التطبيق', providerG.coreMainModel);
                                                },
                                                child: SizedBox(
                                                  height: 27,
                                                  width: 27,
                                                  child:
                                                  SvgPicture.asset(
                                                      ImageLinksConstant.DislikeIcon,
                                                      fit: BoxFit.fitWidth),
                                                ),
                                              ),
                                            ),


                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: Container(
                                        // width: 180,
                                        height:  50,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9),
                                            color: Colors.black.withOpacity(0.4)),
                                        child:
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [




                                            Padding(
                                                padding:
                                                const EdgeInsets.symmetric(horizontal: 15),
                                                child:Text('الصور والفديوهات لا تتناسب مع معلومات المنشور',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)
                                            ),

                                            //Reject btn
                                            Padding(
                                              padding:
                                              const EdgeInsets.symmetric(horizontal: 15),
                                              child:
                                              dataB.isLoading
                                                  ?
                                              Shimmer.fromColors(
                                                baseColor: Colors.grey[300]!,
                                                highlightColor: Colors.grey[100]!,
                                                child: Container(
                                                  height: 27,
                                                  width: 27,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(9),
                                                      color: Colors.black.withOpacity(0.4)),

                                                ),
                                              )
                                                  :
                                              InkWell(
                                                onTap: () async {
                                                  // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                                  // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                                  //if(_myLReelsInCoreMainModel[index].ActionBackOffice.toString()=='reject') return;
                                                  dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'reject','الصور والفديوهات لا تتناسب مع معلومات المنشور', providerG.coreMainModel);
                                                },
                                                child: SizedBox(
                                                  height: 27,
                                                  width: 27,
                                                  child:
                                                  SvgPicture.asset(
                                                      ImageLinksConstant.DislikeIcon,
                                                      fit: BoxFit.fitWidth),
                                                ),
                                              ),
                                            ),






                                          ],
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: Container(
                                        // width: 180,
                                        height:  50,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9),
                                            color: Colors.black.withOpacity(0.4)),
                                        child:
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [




                                            Padding(
                                                padding:
                                                const EdgeInsets.symmetric(horizontal: 15),
                                                child:Text('ملعومات المنشور غير منطقية',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)
                                            ),

                                            //Reject btn
                                            Padding(
                                              padding:
                                              const EdgeInsets.symmetric(horizontal: 15),
                                              child:
                                              dataB.isLoading
                                                  ?
                                              Shimmer.fromColors(
                                                baseColor: Colors.grey[300]!,
                                                highlightColor: Colors.grey[100]!,
                                                child: Container(
                                                  height: 27,
                                                  width: 27,
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(9),
                                                      color: Colors.black.withOpacity(0.4)),

                                                ),
                                              )
                                                  :
                                              InkWell(
                                                onTap: () async {
                                                  // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                                  // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                                  //if(_myLReelsInCoreMainModel[index].ActionBackOffice.toString()=='reject') return;
                                                  dataB.AcceptRejectPending( context, providerG.coreMainModel.id.toString(), myUsersApp_Provider.userApp.token.toString(),'reject','ملعومات المنشور غير منطقية', providerG.coreMainModel);
                                                },
                                                child: SizedBox(
                                                  height: 27,
                                                  width: 27,
                                                  child:
                                                  SvgPicture.asset(
                                                      ImageLinksConstant.DislikeIcon,
                                                      fit: BoxFit.fitWidth),
                                                ),
                                              ),
                                            ),



                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                              ),




                            ],
                          );
                        }
                    )),
                SizedBox(
                    width:  (MediaQuery.of(context).size.width-300)/2,
                    child: AllViewResultFromSearch()),

              ],
            ));
      }
    );
  }
}
