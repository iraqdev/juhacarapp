//Vertical_Viewer_Media

// ignore_for_file: must_be_immutable


import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/GradientContainer.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_constants/localData.dart';
import 'package:juhacar/ramiwork/screen/reels/camera_reels_screen.dart';
import 'package:juhacar/widgets/MyStrokeText.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

import 'ADDADS_ImageViewer.dart';
import 'AddADS_PanoramaViewer.dart';
import 'AddAds_video_reels_player_screen.dart';

class Vertical_Viewer_Media extends StatefulWidget {
  final CoreMainModel coreMainModel;

  final int startIndex;
  final bool itsComeFromDetails;

  const Vertical_Viewer_Media(
      {Key? key, required this.coreMainModel, required this.startIndex, required this.itsComeFromDetails})
      : super(key: key);

  @override
  State<Vertical_Viewer_Media> createState() => _Vertical_Viewer_MediaState();
}

class _Vertical_Viewer_MediaState extends State<Vertical_Viewer_Media> {
  late MyUsersApp_Provider myUsersApp_Provider;
  // late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  // late StoresModel storeModel =
  //     StoresModel.fromMap(StoresModel.staticToJsonID());
  List<CoreMediaTable> listCoreMediaTable = [];


  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    // generalProvider =
    //     Provider.of<GeneralProvider_provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    // storeModel =
    //     StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());

    try {
      listCoreMediaTable = widget.coreMainModel.ListMedia!.toList();
    } catch (exp) {}
  }

  TextStyle textStyle1 = const TextStyle(
    color: Colors.white,
    fontSize: 15,
  );


  bool likeBtnSwitch = false, dislikeBtnSwitch = false, subscribeSwitch = false;
  String subscribeText = 'Subscribe';

  void showAlertDialog(BuildContext context, int index) {
    Widget cancelButton = TextButton(
      child: const Text(
        'Cancel',
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text(
        'Unsubscribe',
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      onPressed: () {
        setState(() {
          subscribeText = 'Subscribe';

          subscribeSwitch = false;
        });
        Navigator.of(context).pop();
      },
    );

    AlertDialog alert = AlertDialog(
      content: Text(
        'Unsubscribe from\n@${listCoreMediaTable[index].StoreId.toString()}?',
        style: const TextStyle(fontSize: 19),
      ),
      actions: [
        cancelButton,
        continueButton,
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  bool isPauseVideo = false;
  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
    isPauseVideo = true;
  }

  // @override
  // bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {

    return (listCoreMediaTable.isNotEmpty)
        ? Scaffold(
      backgroundColor: Colors.black38,
            body:
            PageView.builder(
              //to make the whole page scrollable
              itemCount: listCoreMediaTable.length,
              controller: PageController(

                  initialPage: widget.startIndex, viewportFraction: 1),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                ImageProvider ImageProfile;
                String fileNameForReels ='';
                String OWnerStoreORUserName='';
                try{


                  String IdUserForReels=widget.coreMainModel.UserId.toString();
                  String IdStoreForReels=widget.coreMainModel.StoreId.toString();
                  if(IdUserForReels==IdStoreForReels){
                    fileNameForReels = widget.coreMainModel.UserImg!.filename.toString();
                    OWnerStoreORUserName = widget.coreMainModel.UserName.toString();
                  }else{
                    fileNameForReels = widget.coreMainModel.StoreImgLogo!.filename.toString();
                    OWnerStoreORUserName = widget.coreMainModel.StoreName.toString();
                  }

                  ImageProfile =
                      Image.network(
                        '$imageload${'thumbnail'}$fileNameForReels',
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
                                  .expectedTotalBytes !=
                                  null
                                  ? loadingProgress
                                  .cumulativeBytesLoaded /
                                  loadingProgress
                                      .expectedTotalBytes!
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
                      ).image;


                }catch(exp){
                  ImageProfile =  AssetImage('assets/juhacarimg/car.png');
                }

                return Stack(
                  //to put all other elements on top of the video
                  children: [
                    (isPauseVideo)
                        ? const SizedBox()
                        : ViewerWidget(listCoreMediaTable[index], index),

                    //upper options row
                    Positioned(
                      top: 70,
                      right: 10,
                      child:// back-arrow + shorts-heading row
                      GestureDetector(
                        onTap: () async {
                          // LocalData.cameras =  await availableCameras();
                          // Future.delayed(   const Duration(milliseconds: 200), () {
                          //   //your code goes here
                          //   setState(() {
                          //     isPauseVideo = true;
                          //   });
                          // }).then((value) => {
                          //   if (mounted)
                          //     {
                          //       Navigator.of(context)
                          //           .push(MaterialPageRoute(
                          //         builder: (context) =>
                          //         const CameraReelsScreen(),
                          //       ))
                          //           .then((value) => {
                          //         setState(() {
                          //           isPauseVideo = false;
                          //         })
                          //       })
                          //     }
                          // });
                          setState(() {
                            isPauseVideo = true;
                          });
                          Navigator.of(context).pop();
                        },
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          crossAxisAlignment:
                          CrossAxisAlignment.center,
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(50),
                                  color: Colors.black
                                      .withOpacity(0.4)),
                              child: IconButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                icon: const Icon(
                                  CupertinoIcons.arrow_right,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ),


                          ],
                        ),
                      ),
                    ),

                    //like + dislike + comments + share options
                    Positioned(
                      bottom: 260,
                      right: 10,
                      child:

                      Container(
                        width: 60,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Colors.black.withOpacity(0.4)),
                        child:
                        Column(
                          children: [
                            //like btn
                            Consumer<GCoreMainProvider>(
                                builder: (context, gCoreMainProvider, child)
                                {
                                  CoreReactUserModel coreReactUserModel = gCoreMainProvider.listCoreReactUserModel.firstWhere((element) => element.User_id.toString()==myUsersApp_Provider.userApp.id.toString().toString() && element.Core_id==widget.coreMainModel.id.toString(),orElse: () => CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID()));

                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    child: InkWell(
                                      onTap: () {

                                        if(coreReactUserModel.id.toString().isEmpty){
                                          gCoreMainProvider.ActionLikeUnLikeReact( context,widget.coreMainModel.id.toString(),1,coreReactUserModel.id.toString(),myUsersApp_Provider.userApp.id.toString());
                                        }else{
                                          gCoreMainProvider.ActionLikeUnLikeReact( context,widget.coreMainModel.id.toString(),2,coreReactUserModel.id.toString(),myUsersApp_Provider.userApp.id.toString());
                                        }
                                      },
                                      child:
                                      gCoreMainProvider.isLoadingReact
                                          ?
                                      Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor: Colors.grey[100]!,
                                        child: Container(
                                          height: 36,
                                          width: 36,
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(9),
                                              color: Colors.black.withOpacity(0.4)),

                                        ),
                                      )
                                          :
                                      SizedBox(
                                        height: 36,
                                        width: 36,
                                        child: SvgPicture.asset(

                                            coreReactUserModel.id.toString().isEmpty? ImageLinksConstant.likeIcon:  ImageLinksConstant.likeredIcon,
                                            fit: BoxFit.fitWidth),
                                      ),
                                    ),
                                  );
                                }
                            ),

                            //comment btn
                            Consumer<GCoreMainProvider>(
                                builder: (context, gCoreMainProvider, child)
                                {
                                  return Padding(
                                    padding:
                                    const EdgeInsets.only(bottom: 15),
                                    child:
                                    gCoreMainProvider.isLoading
                                        ?
                                    Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        height: 36,
                                        width: 36,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(9),
                                            color: Colors.black.withOpacity(0.4)),

                                      ),
                                    )
                                        :
                                    InkWell(
                                      onTap: (){

                                        ToWhereListOrRoomFromIneerOurOuter(widget.coreMainModel.id.toString());
                                      },
                                      child: SizedBox(
                                        height: 36,
                                        width: 36,
                                        child: SvgPicture.asset(
                                            ImageLinksConstant
                                                .commentsIcon,
                                            fit: BoxFit.fitWidth),
                                      ),
                                    ),
                                  );
                                }
                            ),

                            // Whatsapp btn
                            Padding(
                              padding:
                              const EdgeInsets.only(bottom: 15),
                              child: InkWell(
                                onTap: () async {

                                  if(widget.coreMainModel.AddEditMode==2){
                                    String title = widget.coreMainModel.Title.toString();
                                    String description = widget.coreMainModel.Title.toString() ;
                                    String mediaUrl = widget.coreMainModel.ListMedia!.firstWhere(
                                            (element) => element.ViewerType == 'Image',
                                        orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())
                                    ).MediaPath!.filename.toString() ;
                                    const typeMedia = "image";
                                    String phoneNumber = widget.coreMainModel.Phone_Contact.toString();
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
                                child: SizedBox(
                                  height: 36,
                                  width: 36,
                                  child: Image.asset( 'assets/images/w3.png', fit: BoxFit.cover),
                                ),
                              ),
                            ),
                            // share btn
                            Padding(
                              padding:
                              const EdgeInsets.only(bottom: 15),
                              child: InkWell(
                                onTap: () {

                                  Share.share(
                                      '$imageload${ widget.coreMainModel.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString()}'
                                  );
                                  //.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())), index)
                                },
                                child: SizedBox(
                                  height: 36,
                                  width: 36,
                                  child: Image.asset(
                                      ImageLinksConstant
                                          .shearIcon,
                                      fit: BoxFit.cover),
                                ),
                              ),
                            ),
                            // PostDetailsScreen


                            // // more btn
                            // Padding(
                            //   padding:
                            //   const EdgeInsets.only(bottom: 15),
                            //   child: InkWell(
                            //     onTap: () {},
                            //     child: const Icon(
                            //       Icons.more_vert,
                            //       color: Colors.white,
                            //       size: 26,
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 0,

                      child: GradientContainer(
                        child: Center(
                          child: Text(
                            'Your content here',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),),
                    // userprofile details
                    Positioned(
                      bottom: 70,
                      right: 10,
                      child:
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            GestureDetector(
                              onTap: (){
                                MyUsersApp_Provider myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                                String token ='';
                                token = myUsersApp_Provider.userApp.token.toString();
                                String URlAvataOwner = '';
                                String NameOwner = '';
                                String OwnerIdUser =widget.coreMainModel.UserId.toString().trim();
                                String OwnerIdStore = widget.coreMainModel.StoreId.toString().trim();
                                String goToStoreOrUser='';
                                if(widget.coreMainModel.UserId.toString().trim()==widget.coreMainModel.StoreId.toString().trim()){
                                  URlAvataOwner = widget.coreMainModel.UserImg!.filename.toString();
                                  NameOwner     = widget.coreMainModel.UserName.toString();
                                  goToStoreOrUser='user';

                                }else{
                                  URlAvataOwner = widget.coreMainModel.StoreImgLogo!.filename.toString();
                                  NameOwner     = widget.coreMainModel.StoreName.toString();
                                  goToStoreOrUser='store';
                                }
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => JuhaProfilePage(StoreIdOut: OwnerIdStore, UserIdOut: OwnerIdUser, typeObjectComT: goToStoreOrUser,)), // Replace YourNextPage with the page you want to navigate to
                                );
                              },
                              child: Container(
                                width:
                                (MediaQuery.of(context).size.width /
                                    4) *
                                    3,
                                child: Row(
                                  children: [
                                    Container(
                                        width: 60,
                                        height: 60 ,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            // color: Colors.yellow
                                            image:
                                            DecorationImage(
                                              image: ImageProfile,
                                              fit: BoxFit.cover,
                                            )
                                        )
                                    ),
                                    Expanded(
                                      child:
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(right: 16),
                                            child: StrokeText(
                                              text: OWnerStoreORUserName,
                                              textSize: 16,
                                              textColor: Colors.white,
                                              strokeColor: Colors.black.withOpacity(0.8),
                                              strokeWidth: 2,
                                            ),

                                          ),

                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),


                            Padding(
                              padding: const EdgeInsets.only(right: 72,top: 4,bottom: 4),
                              child: Container(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: GestureDetector(
                                    onTap: (){
                                      goToViewModeStageDepartment(context,widget.coreMainModel.DepartmentId.toString(),gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((elementDepartment) => elementDepartment.Department.toString()== widget.coreMainModel.DepartmentId.toString(),orElse: ()=> new SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID())).DepartmentAr.toString());
                                      //goToViewModeStageCategory
                                    },
                                    child: Text(
                                      gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((elementDepartment) => elementDepartment.Department.toString()== widget.coreMainModel.DepartmentId.toString(),orElse: ()=> new SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID())).DepartmentAr.toString(),
                                      // widget.coreMainModel.CategoryId
                                      //     .toString(),
                                      textDirection: TextDirection.rtl,
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 72,top: 4,bottom: 4),
                              child: Container(
                                // decoration: BoxDecoration(
                                //     borderRadius:
                                //     BorderRadius.circular(3),
                                //     color: Colors.black.withOpacity(0.4)),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: GestureDetector(
                                    onTap: (){
                                      goToViewModeStageCategory(context,
                                        widget.coreMainModel.DepartmentId.toString(),
                                        widget.coreMainModel.CategoryId.toString(),
                                        gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== widget.coreMainModel.CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString(),

                                      );
                                      //goToViewModeStageCategory
                                    },
                                    child: Text(
                                      gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== widget.coreMainModel.CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString(),
                                      // widget.coreMainModel.CategoryId
                                      //     .toString(),
                                      textDirection: TextDirection.rtl,
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 72,top: 4,bottom: 4),
                              child: Container(
                                // decoration: BoxDecoration(
                                //     borderRadius:
                                //     BorderRadius.circular(3),
                                //     color: Colors.black.withOpacity(0.4)),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    widget.coreMainModel.Title.toString(),
                                    // widget.coreMainModel.CategoryId
                                    //     .toString(),
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // //upper options row
                    // Positioned(
                    //   top: 70,
                    //   right: 10,
                    //   child:// back-arrow + shorts-heading row
                    //   GestureDetector(
                    //     onTap: () async {
                    //       // LocalData.cameras =  await availableCameras();
                    //       // Future.delayed(   const Duration(milliseconds: 200), () {
                    //       //   //your code goes here
                    //       //   setState(() {
                    //       //     isPauseVideo = true;
                    //       //   });
                    //       // }).then((value) => {
                    //       //   if (mounted)
                    //       //     {
                    //       //       Navigator.of(context)
                    //       //           .push(MaterialPageRoute(
                    //       //         builder: (context) =>
                    //       //         const CameraReelsScreen(),
                    //       //       ))
                    //       //           .then((value) => {
                    //       //         setState(() {
                    //       //           isPauseVideo = false;
                    //       //         })
                    //       //       })
                    //       //     }
                    //       // });
                    //       setState(() {
                    //         isPauseVideo = true;
                    //       });
                    //       Navigator.of(context).pop();
                    //     },
                    //     child: Padding(
                    //       padding: const EdgeInsets.all(8.0),
                    //       child: Row(
                    //         mainAxisAlignment:
                    //         MainAxisAlignment.spaceBetween,
                    //         crossAxisAlignment:
                    //         CrossAxisAlignment.center,
                    //         // mainAxisSize: MainAxisSize.min,
                    //         children: [
                    //           Container(
                    //             alignment: Alignment.center,
                    //             width: 64,
                    //             height: 40,
                    //             decoration: BoxDecoration(
                    //                 borderRadius:
                    //                 BorderRadius.circular(50),
                    //                 color: Colors.black
                    //                     .withOpacity(0.4)),
                    //             child:Icon(
                    //               CupertinoIcons.arrow_right,
                    //               color: Colors.white,
                    //               size: 22,
                    //             ),
                    //           ),
                    //
                    //
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    //
                    //
                    // // userprofile details
                    // Positioned(
                    //   bottom: 70,
                    //   right: 10,
                    //   child:
                    //   Directionality(
                    //     textDirection: TextDirection.rtl,
                    //     child: Column(
                    //       mainAxisAlignment: MainAxisAlignment.end,
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //
                    //         GestureDetector(
                    //           onTap: (){
                    //             MyUsersApp_Provider myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                    //             String token ='';
                    //             token = myUsersApp_Provider.userApp.token.toString();
                    //             String URlAvataOwner = '';
                    //             String NameOwner = '';
                    //             String OwnerIdUser =widget.coreMainModel.UserId.toString().trim();
                    //             String OwnerIdStore = widget.coreMainModel.StoreId.toString().trim();
                    //             String goToStoreOrUser='';
                    //             if(widget.coreMainModel.UserId.toString().trim()==widget.coreMainModel.StoreId.toString().trim()){
                    //               URlAvataOwner = widget.coreMainModel.UserImg!.filename.toString();
                    //               NameOwner     = widget.coreMainModel.UserName.toString();
                    //               goToStoreOrUser='user';
                    //
                    //             }else{
                    //               URlAvataOwner = widget.coreMainModel.StoreImgLogo!.filename.toString();
                    //               NameOwner     = widget.coreMainModel.StoreName.toString();
                    //               goToStoreOrUser='store';
                    //             }
                    //             Navigator.push(
                    //               context,
                    //               MaterialPageRoute(builder: (context) => JuhaProfilePage(StoreIdOut: OwnerIdStore, UserIdOut: OwnerIdUser, typeObjectComT: goToStoreOrUser,)), // Replace YourNextPage with the page you want to navigate to
                    //             );
                    //           },
                    //           child: Container(
                    //             width:
                    //             (MediaQuery.of(context).size.width /
                    //                 4) *
                    //                 3,
                    //             child: Row(
                    //               children: [
                    //                 Container(
                    //                     width: 50,
                    //                     height: 50 ,
                    //                     decoration: BoxDecoration(
                    //                         shape: BoxShape.circle,
                    //                         // color: Colors.yellow
                    //                         image:
                    //                         DecorationImage(
                    //                           image:
                    //                           widget.coreMainModel.StoreImgLogo !=null ?
                    //                           Image.network(
                    //                             //userApp.urlImageAvatar!.filename.toString()
                    //                             // '$imageload${"thumbnail"+storeModel.StroeLogoImg!.filename.toString()}',
                    //                             '$imageload${'thumbnail'}${widget.coreMainModel.StoreImgLogo!.filename.toString()}',
                    //                             loadingBuilder:
                    //                                 (BuildContext context,
                    //                                 Widget child,
                    //                                 ImageChunkEvent?
                    //                                 loadingProgress) {
                    //                               if (loadingProgress ==
                    //                                   null) {
                    //                                 return child;
                    //                               }
                    //                               return Center(
                    //                                 child:
                    //                                 CircularProgressIndicator(
                    //                                   value: loadingProgress
                    //                                       .expectedTotalBytes !=
                    //                                       null
                    //                                       ? loadingProgress
                    //                                       .cumulativeBytesLoaded /
                    //                                       loadingProgress
                    //                                           .expectedTotalBytes!
                    //                                       : null,
                    //                                 ),
                    //                               );
                    //                             },
                    //                             // fit: BoxFit.contain,
                    //                             errorBuilder: (context,
                    //                                 exception,
                    //                                 stackTrack) =>
                    //                                 Icon(
                    //                                   Icons.error,
                    //                                   size: 32,
                    //                                 ),
                    //                             // height: 114,
                    //                             // width: 114,
                    //                             // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                    //                             headers: {
                    //                               'Content-Type':
                    //                               'application/json; charset=UTF-8',
                    //                               'x-auth-token':
                    //                               myUsersApp_Provider
                    //                                   .userApp.token
                    //                                   .toString(),
                    //                             },
                    //                           ).image
                    //                               :
                    //                           AssetImage('assets/juhacarimg/car.png')
                    //                           ,
                    //                           fit: BoxFit.cover,
                    //                         )
                    //                     )
                    //                 ),
                    //                 Expanded(
                    //                   child:
                    //                   Column(
                    //                     crossAxisAlignment: CrossAxisAlignment.start,
                    //                     children: [
                    //                       Padding(
                    //                         padding: EdgeInsets.symmetric(
                    //                             horizontal: 5),
                    //                         child: StrokeText(
                    //                           text: listCoreMediaTable[index].StoreName.toString()
                    //                               .toString(),
                    //                           textSize: 16,
                    //                           textColor: Colors.white,
                    //                           strokeColor: Colors.black.withOpacity(0.8),
                    //                           strokeWidth: 2,
                    //                         ),
                    //                         // Text(
                    //                         //   storeModel.TitleStore.toString(), // widget.coreMainModel.StoreId.toString(),
                    //                         //   overflow: TextOverflow.ellipsis,
                    //                         //   style: TextStyle(
                    //                         //     color: Colors.white,
                    //                         //     fontSize: 16,
                    //                         //     fontWeight: FontWeight.bold,
                    //                         //   ),
                    //                         // ),
                    //                       ),
                    //                       // InkWell(
                    //                       //   onTap: () {
                    //                       //     if (subscribeSwitch) {
                    //                       //       // showAlertDialog(context, index);
                    //                       //     } else {
                    //                       //       setState(() {
                    //                       //         subscribeText = 'Subscribed';
                    //                       //
                    //                       //         subscribeSwitch = true;
                    //                       //       });
                    //                       //     }
                    //                       //   },
                    //                       //   child: Container(
                    //                       //     width: 67,
                    //                       //     height: 24,
                    //                       //     alignment: Alignment.center,
                    //                       //     margin: const EdgeInsets.only(left: 8),
                    //                       //     decoration: BoxDecoration(
                    //                       //       color: Colors.black.withOpacity(0.4),
                    //                       //       border: Border.all(
                    //                       //           color: Colors.white, width: 1),
                    //                       //       borderRadius:
                    //                       //       BorderRadius.circular(8),
                    //                       //     ),
                    //                       //     child: const Text(
                    //                       //       "متابعة",
                    //                       //       style: TextStyle(
                    //                       //         color: Colors.white,
                    //                       //         fontSize: 14,
                    //                       //       ),
                    //                       //     ),
                    //                       //   ),
                    //                       // ),
                    //                     ],
                    //                   ),
                    //                 ),
                    //               ],
                    //             ),
                    //           ),
                    //         ),
                    //
                    //
                    //         Padding(
                    //           padding: const EdgeInsets.symmetric(vertical: 2.0),
                    //           child: Container(
                    //             decoration: BoxDecoration(
                    //                 borderRadius:
                    //                 BorderRadius.circular(3),
                    //                 color: Colors.black.withOpacity(0.4)),
                    //             child: Padding(
                    //               padding: EdgeInsets.symmetric(horizontal: 8),
                    //               child: Text(
                    //                 gSpecialLocalDataProvider.ListSettingDepartmentModel.firstWhere((elementDepartment) => elementDepartment.Department.toString()== widget.coreMainModel.DepartmentId.toString(),orElse: ()=> new SettingDepartmentModel.fromMap(SettingDepartmentModel.staticToJsonID())).DepartmentAr.toString(),
                    //                 // widget.coreMainModel.CategoryId
                    //                 //     .toString(),
                    //                 textDirection: TextDirection.rtl,
                    //                 textAlign: TextAlign.right,
                    //                 style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontSize: 18,
                    //                   fontWeight: FontWeight.bold,
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //         Padding(
                    //           padding: const EdgeInsets.symmetric(vertical: 2.0),
                    //           child: Container(
                    //             decoration: BoxDecoration(
                    //                 borderRadius:
                    //                 BorderRadius.circular(3),
                    //                 color: Colors.black.withOpacity(0.4)),
                    //             child: Padding(
                    //               padding: EdgeInsets.symmetric(horizontal: 8),
                    //               child: Text(
                    //                 gSpecialLocalDataProvider.ListSettingCategoriesModel.firstWhere((elementDepartment) => elementDepartment.Categories.toString()== widget.coreMainModel.CategoryId.toString(),orElse: ()=> new SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString(),
                    //                 // widget.coreMainModel.CategoryId
                    //                 //     .toString(),
                    //                 textDirection: TextDirection.rtl,
                    //                 textAlign: TextAlign.right,
                    //                 style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontSize: 18,
                    //                   fontWeight: FontWeight.bold,
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //         Padding(
                    //           padding: const EdgeInsets.symmetric(vertical: 2.0),
                    //           child: Container(
                    //             decoration: BoxDecoration(
                    //                 borderRadius:
                    //                 BorderRadius.circular(3),
                    //                 color: Colors.black.withOpacity(0.4)),
                    //             child: Padding(
                    //               padding: EdgeInsets.symmetric(horizontal: 8),
                    //               child: Text(
                    //                 listCoreMediaTable[index].Title.toString(),
                    //                 // widget.coreMainModel.CategoryId
                    //                 //     .toString(),
                    //                 textDirection: TextDirection.rtl,
                    //                 textAlign: TextAlign.right,
                    //                 style: TextStyle(
                    //                   color: Colors.white,
                    //                   fontSize: 18,
                    //                   fontWeight: FontWeight.bold,
                    //                 ),
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    //
                    // //like + dislike + comments + share options
                    // Positioned(
                    //   bottom: 70,
                    //   left: 10,
                    //   child:
                    //
                    //   Container(
                    //     width: 60,
                    //     decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(9),
                    //         color: Colors.black.withOpacity(0.4)),
                    //     child:
                    //     Column(
                    //       children: [
                    //         //like btn
                    //         Consumer<GCoreMainProvider>(
                    //             builder: (context, gCoreMainProvider, child)
                    //             {
                    //               CoreReactUserModel coreReactUserModel = gCoreMainProvider.listCoreReactUserModel.firstWhere((element) => element.User_id.toString()==myUsersApp_Provider.userApp.id.toString().toString() && element.Core_id==listCoreMediaTable[index].id.toString(),orElse: () => CoreReactUserModel.fromMap(CoreReactUserModel.staticToJsonID()));
                    //
                    //               return Padding(
                    //                 padding: const EdgeInsets.symmetric(
                    //                     vertical: 15),
                    //                 child: InkWell(
                    //                   onTap: () {
                    //
                    //                     if(coreReactUserModel.id.toString().isEmpty){
                    //                       gCoreMainProvider.ActionLikeUnLikeReact( context,listCoreMediaTable[index].id.toString(),1,coreReactUserModel.id.toString(),myUsersApp_Provider.userApp.id.toString());
                    //                     }else{
                    //                       gCoreMainProvider.ActionLikeUnLikeReact( context,listCoreMediaTable[index].id.toString(),2,coreReactUserModel.id.toString(),myUsersApp_Provider.userApp.id.toString());
                    //                     }
                    //                   },
                    //                   child:
                    //                   gCoreMainProvider.isLoadingReact
                    //                       ?
                    //                   Shimmer.fromColors(
                    //                     baseColor: Colors.grey[300]!,
                    //                     highlightColor: Colors.grey[100]!,
                    //                     child: Container(
                    //                       height: 28,
                    //                       width: 28,
                    //                       decoration: BoxDecoration(
                    //                           borderRadius: BorderRadius.circular(9),
                    //                           color: Colors.black.withOpacity(0.4)),
                    //
                    //                     ),
                    //                   )
                    //                       :
                    //                   SizedBox(
                    //                     height: 28,
                    //                     width: 28,
                    //                     child: SvgPicture.asset(
                    //
                    //                         coreReactUserModel.id.toString().isEmpty? ImageLinksConstant.likeIcon:  ImageLinksConstant.likeredIcon,
                    //                         fit: BoxFit.fitWidth),
                    //                   ),
                    //                 ),
                    //               );
                    //             }
                    //         ),
                    //
                    //         //comment btn
                    //         Consumer<GCoreMainProvider>(
                    //             builder: (context, gCoreMainProvider, child)
                    //             {
                    //               return Padding(
                    //                 padding:
                    //                 const EdgeInsets.only(bottom: 15),
                    //                 child:
                    //                 gCoreMainProvider.isLoading
                    //                     ?
                    //                 Shimmer.fromColors(
                    //                   baseColor: Colors.grey[300]!,
                    //                   highlightColor: Colors.grey[100]!,
                    //                   child: Container(
                    //                     height: 28,
                    //                     width: 28,
                    //                     decoration: BoxDecoration(
                    //                         borderRadius: BorderRadius.circular(9),
                    //                         color: Colors.black.withOpacity(0.4)),
                    //
                    //                   ),
                    //                 )
                    //                     :
                    //                 InkWell(
                    //                   onTap: (){
                    //
                    //                     ToWhereListOrRoomFromIneerOurOuter(listCoreMediaTable[index].id.toString());
                    //                   },
                    //                   child: SizedBox(
                    //                     height: 28,
                    //                     width: 28,
                    //                     child: SvgPicture.asset(
                    //                         ImageLinksConstant
                    //                             .commentsIcon,
                    //                         fit: BoxFit.fitWidth),
                    //                   ),
                    //                 ),
                    //               );
                    //             }
                    //         ),
                    //         // Whatsapp btn
                    //         Padding(
                    //           padding:
                    //           const EdgeInsets.only(bottom: 15),
                    //           child: InkWell(
                    //             onTap: () async {
                    //
                    //               if( widget.coreMainModel.AddEditMode==2){
                    //                 String title = widget.coreMainModel.Title.toString();
                    //                 String description = widget.coreMainModel.Title.toString() ;
                    //                 String mediaUrl = listCoreMediaTable[index].MediaPath!.filename.toString() ;
                    //                 String typeMedia =  listCoreMediaTable[index].MediaPath!.filetypa.toString() ;//"image";
                    //                 String phoneNumber =  widget.coreMainModel.Phone_Contact.toString();
                    //                 // Check if phoneNumber is not empty or null
                    //                 if (phoneNumber.isEmpty || phoneNumber == "null") {
                    //                   // If there's no phone number, show a notification (for example, using a SnackBar)
                    //                   ScaffoldMessenger.of(context).showSnackBar(
                    //                       SnackBar(content: Text('You don\'t have a number'))
                    //                   );
                    //                 } else {
                    //                   // If phoneNumber exists, proceed to send the WhatsApp message
                    //                   sendWhatsAppMessage(phoneNumber, title,description,mediaUrl,typeMedia);
                    //
                    //                 }
                    //               }
                    //
                    //             },
                    //             child: SizedBox(
                    //               height: 26,
                    //               width: 26,
                    //               child: Image.asset( 'assets/images/w3.png', fit: BoxFit.cover),
                    //             ),
                    //           ),
                    //         ),
                    //         // share btn
                    //         Padding(
                    //           padding:
                    //           const EdgeInsets.only(bottom: 15),
                    //           child: InkWell(
                    //             onTap: () {
                    //
                    //               Share.share(
                    //                   '$imageload${ widget.coreMainModel.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString()}'
                    //               );
                    //               //.ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())), index)
                    //             },
                    //             child: SizedBox(
                    //               height: 24,
                    //               width: 24,
                    //               child: Image.asset(
                    //                   ImageLinksConstant
                    //                       .shearIcon,
                    //                   fit: BoxFit.cover),
                    //             ),
                    //           ),
                    //         ),
                    //         // PostDetailsScreen
                    //
                    //         // go to Details
                    //         if(widget.coreMainModel.JustReel==false && widget.itsComeFromDetails==false)
                    //           Padding(
                    //             padding:
                    //             const EdgeInsets.only(bottom: 15),
                    //             child: InkWell(
                    //               onTap: () {
                    //                 Navigator.of(context).push(MaterialPageRoute(
                    //                   builder: (context) => PostDetailsScreen(CoreId:  widget.coreMainModel.id.toString(),),
                    //                 ));
                    //               },
                    //               child: SizedBox(
                    //                 height: 24,
                    //                 width: 24,
                    //                 child: SvgPicture.asset(ImageLinksConstant.adsgreen, fit: BoxFit.cover),
                    //               ),
                    //             ),
                    //           ),
                    //         // // more btn
                    //         // Padding(
                    //         //   padding:
                    //         //   const EdgeInsets.only(bottom: 15),
                    //         //   child: InkWell(
                    //         //     onTap: () {},
                    //         //     child: const Icon(
                    //         //       Icons.more_vert,
                    //         //       color: Colors.white,
                    //         //       size: 26,
                    //         //     ),
                    //         //   ),
                    //         // ),
                    //       ],
                    //     ),
                    //   ),
                    // ),

                  ],
                );
              },
            ),
          )
        :
    const Center(
            child: CircularProgressIndicator(),
          );
  }

  Widget ViewerWidget(CoreMediaTable coreMediaTable, int index) {
    Widget Wid = Container(
      margin: const EdgeInsets.all(4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset('assets/juhacarimg/whitejuhacar.png'),
      ),
    );
    switch (coreMediaTable.ViewerType) {
      case 'Image':
        {
          print('Image');
          print(coreMediaTable.AddEditMode);
          Wid = Center(
            child: Container(
              // color: Colors.black,
              margin: const EdgeInsets.all(4),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ADDADS_ImageViewer(
                      FilePathOrURLServer: coreMediaTable.AddEditMode,
                      ImageUrl:
                          coreMediaTable.MediaPath!.filename.toString(),
                      ImageFile: coreMediaTable.photoF,
                      index: index,
                      token:myUsersApp_Provider.userApp.token.toString()
                  )
                  // Image.network(coreMediaTable.MediaPath!.filename.toString()),
                  ),
            ),
          );
          break;
        }
      case 'Video':
        {
          Wid = AddShortsAdsPlayer(
              videoUrl: coreMediaTable.MediaPath!.filename.toString(),
              viewerType: 'Video',
              initStatus: 0,
              FilePathOrURLServer: coreMediaTable.AddEditMode,
              videoFile: coreMediaTable.photoF,
              token:myUsersApp_Provider.userApp.token.toString()
          );
          break;
        }
      case 'Reels':
        {
          Wid = AddShortsAdsPlayer(
            videoUrl: coreMediaTable.MediaPath!.filename.toString(),
            viewerType: 'Reels',
            initStatus: 0,
            FilePathOrURLServer: coreMediaTable.AddEditMode,
            videoFile: coreMediaTable.photoF,
              token:myUsersApp_Provider.userApp.token.toString()
          );
          break;
        }
      case 'Panorama':
        {
          print('Panorama');
          try{
            Wid = AddADS_PanoramaViewer(
              FilePathOrURLServer: coreMediaTable.AddEditMode,
              PanoramahUrl: coreMediaTable.MediaPath!.filename.toString(),
              PanoramahFile: coreMediaTable.photoF ,
                token:myUsersApp_Provider.userApp.token.toString()
            );
          }catch(exp){
            print('Panorama ${exp.toString()}');
          }


          break;
        }
    }

    return Wid;
  }
}

class SpinKitSpinningLines {}
goToViewModeStageDepartment(BuildContext context, String department,String departmentAr) {
  final  gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);


  FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);
  List<SearchDynModel>? textExpr =  [];
  SearchDynModel sdm =   addToTextExpr(
    nameF: CoreMainModel.DepartmentIdFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '=',
    valueF1: department.toString(),
    opr2: '',
    valueF2: '',
  );

  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
  textExpr.add(sdm);
  SearchDynModel sdm3 = addToTextExpr(
    nameF: CoreMainModel.Status_ShowFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '=',
    valueF1: 'online',
    opr2: '',
    valueF2: '',
  );
  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.Status_ShowFN());
  textExpr.add(sdm3);

  SearchDynModel sdm4 = addToTextExpr(
    nameF: CoreMainModel.ActionBackOfficeFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '!=',
    valueF1: 'reject',
    opr2: '',
    valueF2: '',
  );
  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.ActionBackOfficeFN());
  textExpr.add(sdm4);
  List<DeclareBasicField> listDeclareBasicField =[];
  listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.DepartmentIdFN(),idProperty: department,titleProperty: departmentAr,Lock:false,indexProperty:0));
  List<SettingCategoriesModel> listCategoriesAvailable = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((test)=>test.DepartmentId.toString()==department.toString()).toList();
  filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
  filterProvider.setOtherExpr(1, textExpr,listDeclareBasicField);

  Navigator.of(context).pushNamed('/viewmode');
}
goToViewModeStageCategory(BuildContext context,String DepartmentId,String Categories,String  CategoriesTitle) {
  FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);
  List<SearchDynModel>? textExpr =  [];


  final gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
  String departmentAr='';
  String department='';
  gSpecialLocalDataProvider.ListSettingDepartmentModel.forEach((elementDepartment){
    if(elementDepartment.Department.toString()==DepartmentId.toString()){
      // print('found it');
      departmentAr = elementDepartment.DepartmentAr.toString();
      department =elementDepartment.Department.toString();
      SearchDynModel sdm =   addToTextExpr(
        nameF: CoreMainModel.DepartmentIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: elementDepartment.Department.toString(),
        opr2: '',
        valueF2: '',
      );

      textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
      textExpr.add(sdm);
    }
  });
  SearchDynModel sdm2 =   addToTextExpr(
    nameF: CoreMainModel.CategoryIdFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '=',
    valueF1: Categories.toString(),
    opr2: '',
    valueF2: '',
  );

  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.CategoryIdFN());
  textExpr.add(sdm2);

  SearchDynModel sdm3 = addToTextExpr(
    nameF: CoreMainModel.Status_ShowFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '=',
    valueF1: 'online',
    opr2: '',
    valueF2: '',
  );
  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.Status_ShowFN());
  textExpr.add(sdm3);
  SearchDynModel sdm4 = addToTextExpr(
    nameF: CoreMainModel.ActionBackOfficeFN(),
    typeF: 'string',
    haveRange: false,
    opr1: '!=',
    valueF1: 'reject',
    opr2: '',
    valueF2: '',
  );
  textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.ActionBackOfficeFN());
  textExpr.add(sdm4);
  //String typeProperty,String IDp,String Titlep
  List<DeclareBasicField> listDeclareBasicField =[];
  listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.DepartmentIdFN(),idProperty: department,titleProperty: departmentAr,Lock:false,indexProperty:0));
  listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.CategoryIdFN(),idProperty: Categories,titleProperty: CategoriesTitle));
  List<SettingCategoriesModel> listCategoriesAvailable =[];// gSpecialLocalDataProvider.ListSettingCategoriesModel.where((test)=>test.DepartmentId.toString()==department.toString()).toList();
  filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
  filterProvider.setOtherExpr(1, textExpr,listDeclareBasicField);

  Navigator.of(context).pushNamed('/viewmode');
}
