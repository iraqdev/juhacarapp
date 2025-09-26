//Vertical_Viewer_Reels_Genera

// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/FunServices/GradientContainer.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/PopupMenuGeneral.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/ADDADS_ImageViewer.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddADS_PanoramaViewer.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/widgets/MyStrokeText.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

class Vertical_Viewer_Reels_Genera extends StatefulWidget {
  // final List<CoreMainModel> lcoreMainModel;

  final int startIndex;

  final String DepartmentId;
  final String CategoryId;

  const Vertical_Viewer_Reels_Genera(
      {Key? key,
      required this.startIndex,
      required this.DepartmentId,
      required this.CategoryId})
      : super(key: key);

  @override
  State<Vertical_Viewer_Reels_Genera> createState() =>
      _Vertical_Viewer_Reels_GeneraState();
}

class _Vertical_Viewer_Reels_GeneraState
    extends State<Vertical_Viewer_Reels_Genera> {
  late MyUsersApp_Provider myUsersApp_Provider;
  // late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  // late StoresModel storeModel =
  //     StoresModel.fromMap(StoresModel.staticToJsonID());
  // List<CoreMainModel> listCoreMainToReels = [];

  bool isLoadingMore = false;
  late PageController _pageController;
  String token = '';
  void _loadMoreReels() async {
    // استدعاء مزود البيانات لتحميل المزيد من الريلز
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    print(gRefreshWidget_providerProv.lReelsInCoreMainModel.length);
    gRefreshWidget_providerProv.get_lReelsInCoreMainModel(
        token,
        gRefreshWidget_providerProv.lReelsInCoreMainModel.length,
        2,
        widget.DepartmentId,
        widget.CategoryId);
  }

  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    // generalProvider =
    //     Provider.of<GeneralProvider_provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    // storeModel =
    //     StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());

    // try {
    //   listCoreMainToReels = widget.lcoreMainModel.toList();
    // } catch (exp) {}
    _pageController =
        PageController(initialPage: widget.startIndex, viewportFraction: 1);
    _pageController.addListener(() {
      if (_pageController.position.pixels ==
          _pageController.position.maxScrollExtent) {
        print('begin scroll');
        _loadMoreReels();
      }
    });
  }

  TextStyle textStyle1 = const TextStyle(
    color: Colors.white,
    fontSize: 12,
  );

  bool likeBtnSwitch = false, dislikeBtnSwitch = false, subscribeSwitch = false;
  String subscribeText = 'Subscribe';

  void showAlertDialog(BuildContext context, int index) {
    Widget cancelButton = TextButton(
      child: const Text(
        'Cancel',
        style: TextStyle(
          fontSize: 14,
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
          fontSize: 14,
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
        'Unsubscribe from', //\n@${listCoreMainToReels[index].StoreId.toString()}?
        style: const TextStyle(fontSize: 12),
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
    return
        // (listCoreMainToReels.isNotEmpty)
        //   ?
        Scaffold(
      backgroundColor: Colors.black38,
      body:

          // NotificationListener<ScrollNotification>(
          //   onNotification: (ScrollNotification scrollInfo) {
          //     if (scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
          //       print('begin scroll2');
          //       // _loadMoreReels();
          //     }
          //     return true;
          //   },
          //   child:
          Stack(
        children: [
          Consumer<GRefreshWidget_provider>(
              builder: (context, gRefreshProvider, child) {
            return PageView.builder(
              //to make the whole page scrollable
              itemCount: gRefreshProvider.lReelsInCoreMainModel.length,
              // controller: PageController(initialPage: widget.startIndex, viewportFraction: 1),
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return buildReelItem(
                    index, gRefreshProvider.lReelsInCoreMainModel);
              },
            );
          }),
          Consumer<GRefreshWidget_provider>(
            builder: (context, gRefreshProvider, child) {
              return gRefreshProvider.isLoading
                  ? Positioned(
                      bottom: 20,
                      left: MediaQuery.of(context).size.width / 2 - 15,
                      child: CircularProgressIndicator(),
                    )
                  : SizedBox.shrink();
            },
          ),
        ],
      ),
      // )
    );
    //     :
    // const Center(
    //         child: CircularProgressIndicator(),
    //       );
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
                      ImageUrl: coreMediaTable.MediaPath!.filename.toString(),
                      ImageFile: coreMediaTable.photoF,
                      index: index,
                      token: myUsersApp_Provider.userApp.token.toString())
                  // Image.network(coreMediaTable.MediaPath!.filename.toString()),
                  ),
            ),
          );
          break;
        }
      case 'Video':
        {
          Wid = VideoGeneralJuhaPlayer(
              videoUrl: coreMediaTable.MediaPath!.filename.toString(),
              viewerType: 'Video',
              initStatus: 0,
              FilePathOrURLServer: coreMediaTable.AddEditMode,
              videoFile: coreMediaTable.photoF,
              token: myUsersApp_Provider.userApp.token.toString());
          break;
        }
      case 'Reels':
        {
          Wid = VideoGeneralJuhaPlayer(
              videoUrl: coreMediaTable.MediaPath!.filename.toString(),
              viewerType: 'Reels',
              initStatus: 0,
              FilePathOrURLServer: coreMediaTable.AddEditMode,
              videoFile: coreMediaTable.photoF,
              token: myUsersApp_Provider.userApp.token.toString());
          break;
        }
      case 'Panorama':
        {
          print('Panorama');
          try {
            Wid = AddADS_PanoramaViewer(
                FilePathOrURLServer: coreMediaTable.AddEditMode,
                PanoramahUrl: coreMediaTable.MediaPath!.filename.toString(),
                PanoramahFile: coreMediaTable.photoF,
                token: myUsersApp_Provider.userApp.token.toString());
          } catch (exp) {
            print('Panorama ${exp.toString()}');
          }

          break;
        }
    }

    return Wid;
  }

  Widget buildReelItem(int index, List<CoreMainModel> listCoreMainToReels) {
    ImageProvider ImageProfile;
    String fileNameForReels = '';
    String OWnerStoreORUserName = '';
    try {
      String IdUserForReels = listCoreMainToReels[index].UserId.toString();
      String IdStoreForReels = listCoreMainToReels[index].StoreId.toString();
      if (IdUserForReels == IdStoreForReels) {
        fileNameForReels =
            listCoreMainToReels[index].UserImg!.filename.toString();
        OWnerStoreORUserName = listCoreMainToReels[index].UserName.toString();
      } else {
        fileNameForReels =
            listCoreMainToReels[index].StoreImgLogo!.filename.toString();
        OWnerStoreORUserName = listCoreMainToReels[index].StoreName.toString();
      }

      ImageProfile = Image.network(
        '$imageload${'thumbnail'}$fileNameForReels',
        loadingBuilder: (BuildContext context, Widget child,
            ImageChunkEvent? loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
        // fit: BoxFit.contain,
        errorBuilder: (context, exception, stackTrack) => Icon(
          Icons.error,
          size: 32,
        ),
        // height: 114,
        // width: 114,
        // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
        },
      ).image;
    } catch (exp) {
      ImageProfile = AssetImage('assets/juhacarimg/car.png');
    }
    return Stack(
      //to put all other elements on top of the video
      children: [
        (isPauseVideo)
            ? const SizedBox()
            : ViewerWidget(
                listCoreMainToReels[index].ListMedia!.firstWhere(
                    (elementM) => elementM.ViewerType.toString() == 'Reels',
                    orElse: () => CoreMediaTable.fromMap(
                        CoreMediaTable.staticToJsonID())),
                index),

        //upper options row
        Positioned(
          top: 70,
          right: 10,
          child: // back-arrow + shorts-heading row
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.black.withOpacity(0.4)),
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

        Positioned(
          bottom: 0,
          child: GradientContainer(
            child: Center(
              child: Text(
                'Your content here',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        // userprofile details
        Positioned(
          bottom: 70,
          right: 10,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    MyUsersApp_Provider myUsersApp_Provider =
                        Provider.of<MyUsersApp_Provider>(context,
                            listen: false);
                    String token = '';
                    token = myUsersApp_Provider.userApp.token.toString();
                    String URlAvataOwner = '';
                    String NameOwner = '';
                    String OwnerIdUser =
                        listCoreMainToReels[index].UserId.toString().trim();
                    String OwnerIdStore =
                        listCoreMainToReels[index].StoreId.toString().trim();
                    String goToStoreOrUser = '';
                    if (listCoreMainToReels[index].UserId.toString().trim() ==
                        listCoreMainToReels[index].StoreId.toString().trim()) {
                      URlAvataOwner = listCoreMainToReels[index]
                          .UserImg!
                          .filename
                          .toString();
                      NameOwner =
                          listCoreMainToReels[index].UserName.toString();
                      goToStoreOrUser = 'user';
                    } else {
                      URlAvataOwner = listCoreMainToReels[index]
                          .StoreImgLogo!
                          .filename
                          .toString();
                      NameOwner =
                          listCoreMainToReels[index].StoreName.toString();
                      goToStoreOrUser = 'store';
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => JuhaProfilePage(
                                StoreIdOut: OwnerIdStore,
                                UserIdOut: OwnerIdUser,
                                typeObjectComT: goToStoreOrUser,
                              )), // Replace YourNextPage with the page you want to navigate to
                    );
                  },
                  child: Container(
                    width: (MediaQuery.of(context).size.width / 4) * 3,
                    child: Row(
                      children: [
                        Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // color: Colors.yellow
                                image: DecorationImage(
                                  image: ImageProfile,
                                  fit: BoxFit.cover,
                                ))),
                        Expanded(
                          child: Column(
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
                                // Text(
                                //   storeModel.TitleStore.toString(), // widget.coreMainModel.StoreId.toString(),
                                //   overflow: TextOverflow.ellipsis,
                                //   style: TextStyle(
                                //     color: Colors.white,
                                //     fontSize: 16,
                                //     fontWeight: FontWeight.bold,
                                //   ),
                                // ),
                              ),
                              // InkWell(
                              //   onTap: () {
                              //     if (subscribeSwitch) {
                              //       // showAlertDialog(context, index);
                              //     } else {
                              //       setState(() {
                              //         subscribeText = 'Subscribed';
                              //
                              //         subscribeSwitch = true;
                              //       });
                              //     }
                              //   },
                              //   child: Container(
                              //     width: 67,
                              //     height: 24,
                              //     alignment: Alignment.center,
                              //     margin: const EdgeInsets.only(left: 8),
                              //     decoration: BoxDecoration(
                              //       color: Colors.black.withOpacity(0.4),
                              //       border: Border.all(
                              //           color: Colors.white, width: 1),
                              //       borderRadius:
                              //       BorderRadius.circular(8),
                              //     ),
                              //     child: const Text(
                              //       "متابعة",
                              //       style: TextStyle(
                              //         color: Colors.white,
                              //         fontSize: 14,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 72, top: 4, bottom: 4),
                  child: Container(
                    // decoration: BoxDecoration(
                    //     borderRadius:
                    //     BorderRadius.circular(3),
                    //     color: Colors.black.withOpacity(0.4)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: GestureDetector(
                        onTap: () {
                          goToViewModeStageDepartment(
                              context,
                              listCoreMainToReels[index]
                                  .DepartmentId
                                  .toString(),
                              gSpecialLocalDataProvider
                                          .ListSettingDepartmentModel
                                      .firstWhere(
                                          (elementDepartment) =>
                                              elementDepartment.Department
                                                  .toString() ==
                                              listCoreMainToReels[index]
                                                  .DepartmentId
                                                  .toString(),
                                          orElse: () =>
                                              new SettingDepartmentModel
                                                  .fromMap(
                                                  SettingDepartmentModel
                                                      .staticToJsonID()))
                                  .DepartmentAr
                                  .toString());
                          //goToViewModeStageCategory
                        },
                        child: Text(
                          gSpecialLocalDataProvider.ListSettingDepartmentModel
                                  .firstWhere(
                                      (elementDepartment) =>
                                          elementDepartment
                                              .Department.toString() ==
                                          listCoreMainToReels[index]
                                              .DepartmentId
                                              .toString(),
                                      orElse: () =>
                                          new SettingDepartmentModel.fromMap(
                                              SettingDepartmentModel
                                                  .staticToJsonID()))
                              .DepartmentAr
                              .toString(),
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
                  padding: const EdgeInsets.only(right: 72, top: 4, bottom: 4),
                  child: Container(
                    // decoration: BoxDecoration(
                    //     borderRadius:
                    //     BorderRadius.circular(3),
                    //     color: Colors.black.withOpacity(0.4)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: GestureDetector(
                        onTap: () {
                          goToViewModeStageCategory(
                            context,
                            listCoreMainToReels[index].DepartmentId.toString(),
                            listCoreMainToReels[index].CategoryId.toString(),
                            gSpecialLocalDataProvider.ListSettingCategoriesModel
                                    .firstWhere(
                                        (elementDepartment) =>
                                            elementDepartment.Categories
                                                .toString() ==
                                            listCoreMainToReels[index]
                                                .CategoryId
                                                .toString(),
                                        orElse: () =>
                                            new SettingCategoriesModel.fromMap(
                                                SettingCategoriesModel
                                                    .staticToJsonID()))
                                .CategoriesAr
                                .toString(),
                          );
                          //goToViewModeStageCategory
                        },
                        child: Text(
                          gSpecialLocalDataProvider.ListSettingCategoriesModel
                                  .firstWhere(
                                      (elementDepartment) =>
                                          elementDepartment
                                              .Categories.toString() ==
                                          listCoreMainToReels[index]
                                              .CategoryId
                                              .toString(),
                                      orElse: () =>
                                          new SettingCategoriesModel.fromMap(
                                              SettingCategoriesModel
                                                  .staticToJsonID()))
                              .CategoriesAr
                              .toString(),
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
                  padding: const EdgeInsets.only(right: 72, top: 4, bottom: 4),
                  child: Container(
                    // decoration: BoxDecoration(
                    //     borderRadius:
                    //     BorderRadius.circular(3),
                    //     color: Colors.black.withOpacity(0.4)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        listCoreMainToReels[index].Title.toString(),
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

        //like + dislike + comments + share options
        Positioned(
          bottom: 260,
          right: 10,
          child: Container(
            width: 60,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.black.withOpacity(0.4)),
            child: Column(
              children: [
                //like btn
                Consumer<GCoreMainProvider>(
                    builder: (context, gCoreMainProvider, child) {
                  CoreReactUserModel coreReactUserModel =
                      gCoreMainProvider.listCoreReactUserModel.firstWhere(
                          (element) =>
                              element.User_id.toString() ==
                                  myUsersApp_Provider.userApp.id
                                      .toString()
                                      .toString() &&
                              element.Core_id ==
                                  listCoreMainToReels[index].id.toString(),
                          orElse: () => CoreReactUserModel.fromMap(
                              CoreReactUserModel.staticToJsonID()));

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: InkWell(
                      onTap: () {
                        MyUsersApp_Provider userProviderTst =
                            Provider.of<MyUsersApp_Provider>(context,
                                listen: false);
                        if (userProviderTst.userApp.id.toString().isEmpty) {
                          navigateGeustUserToLoginOrCreateAccount(context);
                        } else {
                          if (coreReactUserModel.id.toString().isEmpty) {
                            gCoreMainProvider.ActionLikeUnLikeReact(
                                context,
                                listCoreMainToReels[index].id.toString(),
                                1,
                                coreReactUserModel.id.toString(),
                                myUsersApp_Provider.userApp.id.toString());
                          } else {
                            gCoreMainProvider.ActionLikeUnLikeReact(
                                context,
                                listCoreMainToReels[index].id.toString(),
                                2,
                                coreReactUserModel.id.toString(),
                                myUsersApp_Provider.userApp.id.toString());
                          }
                        }
                      },
                      child: gCoreMainProvider.isLoadingReact
                          ? Shimmer.fromColors(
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
                          : SizedBox(
                              height: 36,
                              width: 36,
                              child: SvgPicture.asset(
                                  coreReactUserModel.id.toString().isEmpty
                                      ? ImageLinksConstant.likeIcon
                                      : ImageLinksConstant.likeredIcon,
                                  fit: BoxFit.fitWidth),
                            ),
                    ),
                  );
                }),

                //comment btn
                Consumer<GCoreMainProvider>(
                    builder: (context, gCoreMainProvider, child) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: gCoreMainProvider.isLoading
                        ? Shimmer.fromColors(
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
                        : InkWell(
                            onTap: () {
                              MyUsersApp_Provider userProviderTst =
                                  Provider.of<MyUsersApp_Provider>(context,
                                      listen: false);
                              if (userProviderTst.userApp.id
                                  .toString()
                                  .isEmpty) {
                                navigateGeustUserToLoginOrCreateAccount(
                                    context);
                              } else {
                                print(listCoreMainToReels[index].id.toString());
                                ToWhereListOrRoomFromIneerOurOuter(
                                    listCoreMainToReels[index].id.toString());
                              }
                            },
                            child: SizedBox(
                              height: 36,
                              width: 36,
                              child: SvgPicture.asset(
                                  ImageLinksConstant.commentsIcon,
                                  fit: BoxFit.fitWidth),
                            ),
                          ),
                  );
                }),

                // Whatsapp btn
                listCoreMainToReels[index].AddEditMode == 2 &&
                        listCoreMainToReels[index].Phone_Contact!.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: InkWell(
                          onTap: () async {
                            if (listCoreMainToReels[index].AddEditMode == 2) {
                              String title =
                                  listCoreMainToReels[index].Title.toString();
                              String description =
                                  listCoreMainToReels[index].Title.toString();
                              String mediaUrl = listCoreMainToReels[index]
                                  .ListMedia!
                                  .firstWhere(
                                      (element) =>
                                          element.ViewerType == 'Image',
                                      orElse: () => CoreMediaTable.fromMap(
                                          CoreMediaTable.staticToJsonID()))
                                  .MediaPath!
                                  .filename
                                  .toString();
                              const typeMedia = "image";
                              String phoneNumber = listCoreMainToReels[index]
                                  .Phone_Contact
                                  .toString();
                              // Check if phoneNumber is not empty or null
                              if (phoneNumber.isEmpty ||
                                  phoneNumber == "null") {
                                // If there's no phone number, show a notification (for example, using a SnackBar)
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text('الرييلز لا يحتوي رقم')));
                              } else {
                                // If phoneNumber exists, proceed to send the WhatsApp message
                                sendWhatsAppMessage(phoneNumber, title,
                                    description, mediaUrl, typeMedia);
                              }
                            }
                          },
                          child: SizedBox(
                            height: 36,
                            width: 36,
                            child: Image.asset('assets/images/w3.png',
                                fit: BoxFit.cover),
                          ),
                        ),
                      )
                    : SizedBox.shrink(),

                // // share btn
                Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: InkWell(
                    onTap: () {
                      Share.share(
                          '$imageload${listCoreMainToReels[index].ListMedia!.firstWhere((elementM) => elementM.ViewerType.toString() == 'Reels', orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())).MediaPath!.filename.toString()}');
                      //   .ListMedia!.firstWhere((elementM)=> elementM.ViewerType.toString()=='Reels', orElse:()=>CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())), index)
                    },
                    child: SizedBox(
                      height: 36,
                      width: 36,
                      child: Image.asset(ImageLinksConstant.shearIcon,
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
                // PostDetailsScreen

                if (listCoreMainToReels[index].JustReel == false)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: InkWell(
                      onTap: () {
                        print('hello');
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => PostDetailsScreen(
                            CoreId: listCoreMainToReels[index].id.toString(),
                          ),
                        ));
                      },
                      child: SizedBox(
                          height: 36,
                          width: 36,
                          child: Icon(
                            Icons.info_outline,
                            size: 36,
                            color: Colors.white,
                          )
                          //SvgPicture.asset(ImageLinksConstant.adsgreen, fit: BoxFit.cover),
                          ),
                    ),
                  ),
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

        //Create Reels
        Positioned(
          top: 70,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  print('add');
                  CoreMainModel coreMainModel =
                      new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
                  coreMainModel.JustReel = true;
                  AddRLSFunServicesG(context, 1, coreMainModel, false);
                },
                child: Container(
                    height: 50,
                    // margin: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Text(
                            'آنشاء رييلز',
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          SvgPicture.asset(
                            ImageLinksConstant.reelsadd,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    )),
              ),
            ],
          ),
        ),

        Positioned(
          top: 70,
          left: 10,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Container(
              height: 50,
              // margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: checkOwner.checkOwnerByIDForCore(
                        myUsersApp_Provider.userApp, listCoreMainToReels[index])
                    ? BuildPopupMenuForFeedBack(
                        context, listCoreMainToReels[index])
                    : BuildPopupMenuForFeedBack(
                        context, listCoreMainToReels[index],
                        colorP: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void goToViewModeStageAI(BuildContext context, String id, String name) {
    // Get the necessary providers
    final gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    final filterProvider = Provider.of<FilterProvider>(context, listen: false);

    // Prepare the filter expression based on department or category
    List<SearchDynModel>? textExpr = [];

    if (id.isNotEmpty) {
      // Add department or category filter
      SearchDynModel sdm = addToTextExpr(
        nameF: id.contains("Department")
            ? CoreMainModel.DepartmentIdFN()
            : CoreMainModel.CategoryIdFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: id,
        opr2: '',
        valueF2: '',
      );
      textExpr.add(sdm);
    }

    // Set additional filters (e.g., show only online and non-rejected posts)
    SearchDynModel sdmShowOnline = addToTextExpr(
      nameF: CoreMainModel.Status_ShowFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: 'online',
      opr2: '',
      valueF2: '',
    );
    textExpr.add(sdmShowOnline);

    SearchDynModel sdmNotRejected = addToTextExpr(
      nameF: CoreMainModel.ActionBackOfficeFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '!=',
      valueF1: 'reject',
      opr2: '',
      valueF2: '',
    );
    textExpr.add(sdmNotRejected);

    // Set the filter expression in the FilterProvider
    filterProvider.setOtherExpr(1, textExpr, []);

    // Navigate to the View Mode with the applied filters
    Navigator.of(context).pushNamed('/viewmode');
  }

  goToViewModeStageDepartment(
      BuildContext context, String department, String departmentAr) {
    final gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    List<SearchDynModel>? textExpr = [];
    SearchDynModel sdm = addToTextExpr(
      nameF: CoreMainModel.DepartmentIdFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: department.toString(),
      opr2: '',
      valueF2: '',
    );

    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.DepartmentIdFN());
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
    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.Status_ShowFN());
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
    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
    textExpr.add(sdm4);
    List<DeclareBasicField> listDeclareBasicField = [];
    listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: CoreMainModel.DepartmentIdFN(),
        idProperty: department,
        titleProperty: departmentAr,
        Lock: false,
        indexProperty: 0));
    List<SettingCategoriesModel> listCategoriesAvailable =
        gSpecialLocalDataProvider.ListSettingCategoriesModel.where(
                (test) => test.DepartmentId.toString() == department.toString())
            .toList();
    filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
    filterProvider.setOtherExpr(1, textExpr, listDeclareBasicField);

    Navigator.of(context).pushNamed('/viewmode');
  }

  goToViewModeStageCategory(BuildContext context, String DepartmentId,
      String Categories, String CategoriesTitle) {
    FilterProvider filterProvider =
        Provider.of<FilterProvider>(context, listen: false);
    List<SearchDynModel>? textExpr = [];

    final gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    String departmentAr = '';
    String department = '';
    gSpecialLocalDataProvider.ListSettingDepartmentModel.forEach(
        (elementDepartment) {
      if (elementDepartment.Department.toString() == DepartmentId.toString()) {
        // print('found it');
        departmentAr = elementDepartment.DepartmentAr.toString();
        department = elementDepartment.Department.toString();
        SearchDynModel sdm = addToTextExpr(
          nameF: CoreMainModel.DepartmentIdFN(),
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: elementDepartment.Department.toString(),
          opr2: '',
          valueF2: '',
        );

        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.DepartmentIdFN());
        textExpr.add(sdm);
      }
    });
    SearchDynModel sdm2 = addToTextExpr(
      nameF: CoreMainModel.CategoryIdFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: Categories.toString(),
      opr2: '',
      valueF2: '',
    );

    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.CategoryIdFN());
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
    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.Status_ShowFN());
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
    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
    textExpr.add(sdm4);
    //String typeProperty,String IDp,String Titlep
    List<DeclareBasicField> listDeclareBasicField = [];
    listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: CoreMainModel.DepartmentIdFN(),
        idProperty: department,
        titleProperty: departmentAr,
        Lock: false,
        indexProperty: 0));
    listDeclareBasicField.add(new DeclareBasicField(
        typeProperty: CoreMainModel.CategoryIdFN(),
        idProperty: Categories,
        titleProperty: CategoriesTitle));
    List<SettingCategoriesModel> listCategoriesAvailable =
        []; // gSpecialLocalDataProvider.ListSettingCategoriesModel.where((test)=>test.DepartmentId.toString()==department.toString()).toList();
    filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
    filterProvider.setOtherExpr(1, textExpr, listDeclareBasicField);

    Navigator.of(context).pushNamed('/viewmode');
  }
}

class SpinKitSpinningLines {}
