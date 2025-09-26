//Vertical_Viewer_Reels_Admin

// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/ADDADS_ImageViewer.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddADS_PanoramaViewer.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/SelectedIndexCoreToReviweProvider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/widgets/MyStrokeText.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class Vertical_Viewer_Reels_Admin extends StatefulWidget {
  final List<CoreMainModel> lcoreMainModel;
  final double widthScreen;
  final double screenHeight;

  const Vertical_Viewer_Reels_Admin(
      {Key? key,
      required this.lcoreMainModel,
      required this.widthScreen,
      required this.screenHeight})
      : super(key: key);

  @override
  State<Vertical_Viewer_Reels_Admin> createState() =>
      _Vertical_Viewer_Reels_AdminState();
}

class _Vertical_Viewer_Reels_AdminState
    extends State<Vertical_Viewer_Reels_Admin> {
  late MyUsersApp_Provider myUsersApp_Provider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;

  late PageController _pageController; // Initialize with 0
// In your widget that needs to access the provider
//   final GlobalKey<_Vertical_Viewer_Reels_AdminState> _myWidgetKey = GlobalKey<_Vertical_Viewer_Reels_AdminState>();

  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    final selectedIndexCoreToReviweProvider =
        Provider.of<SelectedIndexCoreToReviweProvider>(context, listen: false);
    _pageController = PageController(initialPage: 0, viewportFraction: 1);
    _pageController.addListener(() {
      if (_pageController.page == _pageController.page!.roundToDouble()) {
        int currentPage = _pageController.page!
            .toInt(); // Get the current page (rounded to nearest integer)
        print("Current Page: $currentPage"); // Or use currentPage as needed
        // You can also update your provider or any other state here based on the currentPage
        // if(currentPage != selectedIndexCoreToReviweProvider.selectedIndexRS) {
        print("we go : $currentPage"); // Or use currentPage as needed
        selectedIndexCoreToReviweProvider.setSelectedIndexRS(currentPage);
        // }
      }
    });
  }

  TextStyle textStyle1 = const TextStyle(
    color: Colors.white,
    fontSize: 15,
  );

  bool isPauseVideo = false;
  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
    isPauseVideo = true;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  } // @override

  // bool get wantKeepAlive => true;
  void gotoNextPage(int SelectedIndexPV) {
    print('gotoNextPage $SelectedIndexPV');
    final gRefreshWidget_provider =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    if (gRefreshWidget_provider.isLoading == true) return;
    if (SelectedIndexPV >
        gRefreshWidget_provider.myLReelsInCoreMainModel.length) return;
    if (gRefreshWidget_provider.myLReelsInCoreMainModel.length > 0) {
      // SelectedIndexPVProvider.addListener(() {  });
      _pageController.animateToPage(
        SelectedIndexPV,
        duration:
            Duration(milliseconds: 300), // Adjust animation duration as needed
        curve: Curves.easeInOut,
      );
      //GRefreshWidget_provider
    }
  }

  @override
  Widget build(BuildContext context) {
    return
        // (listCoreMainToReels.isNotEmpty)
        //   ?
        Scaffold(
            // key: _myWidgetKey,
            backgroundColor: Colors.black38,
            body: Consumer<SelectedIndexCoreToReviweProvider>(
                builder: (context, selectedIndexProvider, child) {
              print(
                  'selectedIndexProvider.lengthList ${selectedIndexProvider.lengthList}');
              print(
                  'selectedIndexProvider.selectedIndexPV ${selectedIndexProvider.selectedIndexPV}');
              print(
                  'selectedIndexProvider.selectedIndexRS ${selectedIndexProvider.selectedIndexRS}');
              if (selectedIndexProvider.selectedIndexPV !=
                  selectedIndexProvider.selectedIndexRS) {
                gotoNextPage(selectedIndexProvider.selectedIndexPV);
              }

              return Consumer<GRefreshWidget_provider>(
                  builder: (context, dataB, child) {
                if (dataB.isLoading == true) {
                  return Center(
                      child: Container(
                          height: 100,
                          width: 100,
                          child: CircularProgressIndicator()));
                }
                List<CoreMainModel> _myLReelsInCoreMainModel =
                    dataB.myLReelsInCoreMainModel.toList();
                print(
                    'selectedIndexProvider.lengthList ${selectedIndexProvider.lengthList}');
                print(
                    '_myLReelsInCoreMainModel ${_myLReelsInCoreMainModel.length}');
                if ((selectedIndexProvider.lengthList !=
                        _myLReelsInCoreMainModel.length) &&
                    (_myLReelsInCoreMainModel.length > 0)) {
                  final selectedIndexCoreToReviweProvider =
                      Provider.of<SelectedIndexCoreToReviweProvider>(context,
                          listen: false);
                  print('after V');
                  selectedIndexCoreToReviweProvider
                      .setSelectedIndexPVWitToVirtical(
                          selectedIndexProvider.selectedIndexPV,
                          _myLReelsInCoreMainModel.length);
                }
                if ((_myLReelsInCoreMainModel.length == 0)) {
                  return Center(
                      child: Container(
                    height: 100,
                    width: 100,
                    child: Text('No data'),
                  ));
                }
                return PageView.builder(
                  //to make the whole page scrollable
                  itemCount: _myLReelsInCoreMainModel.length,
                  controller:
                      _pageController, // PageController( initialPage: selectedIndexProvider.selectedIndex, viewportFraction: 1),
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    print(index);
                    ImageProvider ImageProfile;
                    String fileNameForReels = '';
                    String OWnerStoreORUserName = '';
                    try {
                      String IdUserForReels =
                          _myLReelsInCoreMainModel[index].UserId.toString();
                      String IdStoreForReels =
                          _myLReelsInCoreMainModel[index].StoreId.toString();
                      if (IdUserForReels == IdStoreForReels) {
                        fileNameForReels = _myLReelsInCoreMainModel[index]
                            .UserImg!
                            .filename
                            .toString();
                        OWnerStoreORUserName =
                            _myLReelsInCoreMainModel[index].UserName.toString();
                      } else {
                        fileNameForReels = _myLReelsInCoreMainModel[index]
                            .StoreImgLogo!
                            .filename
                            .toString();
                        OWnerStoreORUserName = _myLReelsInCoreMainModel[index]
                            .StoreName
                            .toString();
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
                          'x-auth-token':
                              myUsersApp_Provider.userApp.token.toString(),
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
                                _myLReelsInCoreMainModel[index]
                                    .ListMedia!
                                    .firstWhere(
                                        (elementM) =>
                                            elementM.ViewerType.toString() ==
                                            'Reels',
                                        orElse: () => CoreMediaTable.fromMap(
                                            CoreMediaTable.staticToJsonID())),
                                index),

                        //upper  options row
                        Positioned(
                          top: 70,
                          left: (widget.widthScreen / 2) - 60,
                          child: // back-arrow + shorts-heading row
                              GestureDetector(
                            onTap: () async {
                              final selectedIndexCoreToReviweProvider = Provider
                                  .of<SelectedIndexCoreToReviweProvider>(
                                      context,
                                      listen: false);
                              selectedIndexCoreToReviweProvider
                                  .setSelectedIndexPV(index - 1,
                                      _myLReelsInCoreMainModel.length);
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                // mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: 64,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: const Icon(
                                      CupertinoIcons.arrow_up,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        //down options row
                        Positioned(
                          bottom: 70,
                          left: (widget.widthScreen / 2) - 60,
                          child: // back-arrow + shorts-heading row
                              GestureDetector(
                            onTap: () async {
                              final selectedIndexCoreToReviweProvider = Provider
                                  .of<SelectedIndexCoreToReviweProvider>(
                                      context,
                                      listen: false);
                              selectedIndexCoreToReviweProvider
                                  .setSelectedIndexPV(index + 1,
                                      _myLReelsInCoreMainModel.length);
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                // mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: 64,
                                    height: 40,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: const Icon(
                                      CupertinoIcons.arrow_down,
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                ],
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
                                Container(
                                  width:
                                      (MediaQuery.of(context).size.width / 4) *
                                          3,
                                  child: Row(
                                    children: [
                                      Container(
                                          width: 50,
                                          height: 50,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              // color: Colors.yellow
                                              image: DecorationImage(
                                                image: ImageProfile,
                                                fit: BoxFit.cover,
                                              ))),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              child: StrokeText(
                                                text: OWnerStoreORUserName,
                                                textSize: 16,
                                                textColor: Colors.white,
                                                strokeColor: Colors.black
                                                    .withOpacity(0.8),
                                                strokeWidth: 2,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(
                                        gSpecialLocalDataProvider
                                                    .ListSettingDepartmentModel
                                                .firstWhere(
                                                    (elementDepartment) =>
                                                        elementDepartment
                                                                .Department
                                                            .toString() ==
                                                        _myLReelsInCoreMainModel[
                                                                index]
                                                            .DepartmentId
                                                            .toString(),
                                                    orElse: () =>
                                                        new SettingDepartmentModel
                                                            .fromMap(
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
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(
                                        gSpecialLocalDataProvider
                                                    .ListSettingCategoriesModel
                                                .firstWhere(
                                                    (elementDepartment) =>
                                                        elementDepartment
                                                                .Categories
                                                            .toString() ==
                                                        _myLReelsInCoreMainModel[
                                                                index]
                                                            .CategoryId
                                                            .toString(),
                                                    orElse: () =>
                                                        new SettingCategoriesModel
                                                            .fromMap(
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
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        color: Colors.black.withOpacity(0.4)),
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(
                                        _myLReelsInCoreMainModel[index]
                                            .Title
                                            .toString(),
                                        // widget.coreMainModel.CategoryId
                                        //     .toString(),
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        //like + pending
                        Positioned(
                          bottom: (widget.screenHeight / 3),
                          left: 10,
                          right: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              // width: 180,
                              height: 100,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9),
                                  color: Colors.black.withOpacity(0.4)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  //Accept btn
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: dataB.isLoading
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: Colors.black
                                                      .withOpacity(0.4)),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'accept'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              if (_myLReelsInCoreMainModel[
                                                          index]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'accept') return;
                                              dataB.AcceptRejectAndRemoveItem(
                                                  context,
                                                  false,
                                                  index,
                                                  _myLReelsInCoreMainModel[
                                                          index]
                                                      .id
                                                      .toString(),
                                                  myUsersApp_Provider
                                                      .userApp.token
                                                      .toString(),
                                                  'accept',
                                                  'accept');
                                            },
                                            child: SizedBox(
                                              height: 50,
                                              width: 50,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant
                                                      .LikeGreenIcon,
                                                  fit: BoxFit.fitWidth),
                                            ),
                                          ),
                                  ),

                                  //pending btn
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: dataB.isLoading
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: Colors.black
                                                      .withOpacity(0.4)),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'accept'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              if (_myLReelsInCoreMainModel[
                                                          index]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'pending') return;
                                              dataB.AcceptRejectAndRemoveItem(
                                                  context,
                                                  false,
                                                  index,
                                                  _myLReelsInCoreMainModel[
                                                          index]
                                                      .id
                                                      .toString(),
                                                  myUsersApp_Provider
                                                      .userApp.token
                                                      .toString(),
                                                  'pending',
                                                  'pending');
                                            },
                                            child: SizedBox(
                                              height: 50,
                                              width: 50,
                                              child: Icon(
                                                Icons.ac_unit_outlined,
                                                color: Colors.white,
                                              ),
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
                          bottom: (widget.screenHeight / 3) + 100 + 16,
                          left: 10,
                          right: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              // width: 180,
                              height: 100,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9),
                                  color: Colors.black.withOpacity(0.4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Text(
                                        'المنشور لا يتناسب مع خصوصية التطبيق',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      )),
                                  //Reject btn
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: dataB.isLoading
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: Colors.black
                                                      .withOpacity(0.4)),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              if (_myLReelsInCoreMainModel[
                                                          index]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'reject') return;
                                              dataB.AcceptRejectAndRemoveItem(
                                                  context,
                                                  false,
                                                  index,
                                                  _myLReelsInCoreMainModel[
                                                          index]
                                                      .id
                                                      .toString(),
                                                  myUsersApp_Provider
                                                      .userApp.token
                                                      .toString(),
                                                  'reject',
                                                  'المنشور لا يتناسب مع خصوصية التطبيق');
                                            },
                                            child: SizedBox(
                                              height: 50,
                                              width: 50,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant
                                                      .DislikeIcon,
                                                  fit: BoxFit.fitWidth),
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
                          bottom: (widget.screenHeight / 3) + 200 + 32,
                          left: 10,
                          right: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              // width: 180,
                              height: 100,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9),
                                  color: Colors.black.withOpacity(0.4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Text(
                                        'الصور والفديوهات لا تتناسب مع معلومات المنشور',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      )),

                                  //Reject btn
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: dataB.isLoading
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: Colors.black
                                                      .withOpacity(0.4)),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              if (_myLReelsInCoreMainModel[
                                                          index]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'reject') return;
                                              dataB.AcceptRejectAndRemoveItem(
                                                  context,
                                                  false,
                                                  index,
                                                  _myLReelsInCoreMainModel[
                                                          index]
                                                      .id
                                                      .toString(),
                                                  myUsersApp_Provider
                                                      .userApp.token
                                                      .toString(),
                                                  'reject',
                                                  'الصور والفديوهات لا تتناسب مع معلومات المنشور');
                                            },
                                            child: SizedBox(
                                              height: 50,
                                              width: 50,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant
                                                      .DislikeIcon,
                                                  fit: BoxFit.fitWidth),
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
                          bottom: (widget.screenHeight / 3) + 300 + 48,
                          left: 10,
                          right: 10,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              // width: 180,
                              height: 100,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9),
                                  color: Colors.black.withOpacity(0.4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 15),
                                      child: Text(
                                        'ملعومات المنشور غير منطقية',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold),
                                      )),

                                  //Reject btn
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 15),
                                    child: dataB.isLoading
                                        ? Shimmer.fromColors(
                                            baseColor: Colors.grey[300]!,
                                            highlightColor: Colors.grey[100]!,
                                            child: Container(
                                              height: 52,
                                              width: 52,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: Colors.black
                                                      .withOpacity(0.4)),
                                            ),
                                          )
                                        : InkWell(
                                            onTap: () async {
                                              // MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                              // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(), _myLReelsInCoreMainModel[index].id.toString(),{'ActionBackOffice':'reject'},myUsersApp_Provider.userApp.token.toString() ,context);
                                              if (_myLReelsInCoreMainModel[
                                                          index]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'reject') return;
                                              dataB.AcceptRejectAndRemoveItem(
                                                  context,
                                                  false,
                                                  index,
                                                  _myLReelsInCoreMainModel[
                                                          index]
                                                      .id
                                                      .toString(),
                                                  myUsersApp_Provider
                                                      .userApp.token
                                                      .toString(),
                                                  'reject',
                                                  'ملعومات المنشور غير منطقية');
                                            },
                                            child: SizedBox(
                                              height: 50,
                                              width: 50,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant
                                                      .DislikeIcon,
                                                  fit: BoxFit.fitWidth),
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              });
            }));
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
}
