import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/hayderWid/buttonBackOfficeAction.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Reels.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/SelectedIndexCoreToReviweProvider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';

import 'Vertical_Viewer_Reels_Admin.dart';

class MaangaeReelsAdmin extends StatefulWidget {
  const MaangaeReelsAdmin({super.key});

  @override
  State<MaangaeReelsAdmin> createState() => _MaangaeReelsAdminState();
}

class _MaangaeReelsAdminState extends State<MaangaeReelsAdmin>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  // String _selectedAction = 'pending';
  final ValueNotifier<String> _selectedActionNotifier =
      ValueNotifier<String>('pending');

  int haveReels = 0;
  late MyUsersApp_Provider userProvider;
  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//SelectedIndexCoreToReviweProvider
    getDatAllShort(userProvider.userApp.token.toString());
  }

  Future<void> getDatAllShort(String token) async {
    print('after M');
    SelectedIndexCoreToReviweProvider selectedIndexCoreToReviweProvider =
        Provider.of<SelectedIndexCoreToReviweProvider>(context, listen: false);
    selectedIndexCoreToReviweProvider.setSelectedIndexPVWitToMain(0, 0);

    List<SearchDynModel>? textExpr = [];
    SearchDynModel sdm1 = addToTextExpr(
      nameF: CoreMainModel.JustReelFN(),
      typeF: 'boolean',
      haveRange: false,
      opr1: '=',
      valueF1: true,
      opr2: '',
      valueF2: '',
    );

    // bool showAction=false;
    String role = userProvider.userApp.role.toString();
    String idOwnerUser = role == 'store'
        ? userProvider.userApp.StoreID.toString()
        : userProvider.userApp.id.toString();
    String nameF =
        role == 'store' ? CoreMainModel.StoreIdFN() : CoreMainModel.UserIdFN();
    // String idOwnerCore = role=='store'?coreMainModel.StoreID.toString():coreMainModel.UserId.toString();
    // if(idOwnerCore==idOwnerUser){
    //   showAction=true;
    // }
    // SearchDynModel sdm2 = addToTextExpr(
    //   nameF: nameF,
    //   typeF: 'string',
    //   haveRange: false,
    //   opr1: '=',
    //   valueF1: idOwnerUser,
    //   opr2: '',
    //   valueF2: '',
    // );

    textExpr
        .removeWhere((element) => element.nameF == CoreMainModel.JustReelFN());
    textExpr.add(sdm1);
    // textExpr.add(sdm2);
    SearchDynModel sdm3 = addToTextExpr(
      nameF: CoreMainModel.ActionBackOfficeFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: _selectedActionNotifier.value.toString(),
      opr2: '',
      valueF2: '',
    );
    textExpr.removeWhere(
        (element) => element.nameF == CoreMainModel.ActionBackOfficeFN());
    textExpr.add(sdm3);
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    gRefreshWidget_providerProv.get_MylReelsInCoreMainModel(
        token, 0, 30, textExpr);

    // futureShortVideosData = CentralGetCOREWithTypeFilter().getShortsData(userProvider.userApp.token.toString());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    double firstPart = (5 / 6) * MediaQuery.of(context).size.width;
    double secondPart = (1 / 6) * MediaQuery.of(context).size.width;
    // الحصول على أبعاد الشاشة

    double screenWidthForReelsThumbale = firstPart * 0.6;
    double screenWidthForReelsVirticalViwe = firstPart * 0.4;
    double screenHeight = MediaQuery.of(context).size.height - 100;

    // تحديد نسبة معينة من أبعاد الشاشة للحفاظ على نسبة العرض إلى الارتفاع
    double responsiveHeight = screenWidthForReelsThumbale *
        0.3; // على سبيل المثال: 30% من ارتفاع الشاشة
    double responsiveWidth =
        screenWidthForReelsThumbale * 0.2; // على سبيل المثال: 20% من عرض الشاشة

    // // الحفاظ على نفس نسبة العرض إلى الارتفاع
    // double aspectRatio = 121 / 216;
    // // height: responsiveHeight-44,
    // // width: responsiveWidth-14,
    // if (responsiveWidth / responsiveHeight > aspectRatio) {
    //   responsiveWidth = responsiveHeight * aspectRatio;
    // } else {
    //   responsiveHeight = responsiveWidth / aspectRatio;
    // }

    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    /*
    data.myLReelsInCoreMainModel.length==0?
                   Center(child: SizedBox.shrink()):

     */
    return
        //SelectedIndexCoreToReviweProvider
        Consumer<SelectedIndexCoreToReviweProvider>(
            builder: (context, selectedIndexProvider, child) {
      return Consumer<GRefreshWidget_provider>(
          builder: (context, dataB, child) {
        List<CoreMainModel> _myLReelsInCoreMainModel =
            dataB.myLReelsInCoreMainModel.toList();

        return Row(
          children: [
            Container(
              height: screenHeight,
              width: screenWidthForReelsVirticalViwe,
              color: Colors.amberAccent,
              child: dataB.isLoading == true
                  ? Center(
                      child: Container(
                          height: 100,
                          width: 100,
                          child: CircularProgressIndicator()))
                  : Vertical_Viewer_Reels_Admin(
                      lcoreMainModel: _myLReelsInCoreMainModel,
                      widthScreen: screenWidthForReelsVirticalViwe,
                      screenHeight: screenHeight,
                    ),
            ),
            Container(
                height: screenHeight,
                width: screenWidthForReelsThumbale,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        // margin: const EdgeInsets.only(left: 14, right: 14, top: 10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                const Text(
                                  ' المقاطع القصيرة',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12),
                                ),
                                Container(
                                  margin: const EdgeInsets.all(5),
                                  height: 20,
                                  width: 20,
                                  child: SvgPicture.asset(
                                      ImageLinksConstant.videoPlay,
                                      fit: BoxFit.fitWidth),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                MyActionButton(
                                  label: 'Reject',
                                  selectedColor: Colors.red,
                                  onPressed: () {
                                    // Handle Reject action
                                    _selectedActionNotifier.value = 'reject';
                                    setState(() {});
                                    getDatAllShort(
                                        userProvider.userApp.token.toString());
                                  },
                                  selectedActionNotifier:
                                      _selectedActionNotifier,
                                ),
                                SizedBox(width: 8),
                                MyActionButton(
                                  label: 'Accept',
                                  selectedColor: Colors.green,
                                  onPressed: () {
                                    // Handle Accept action
                                    _selectedActionNotifier.value = 'accept';
                                    setState(() {});
                                    getDatAllShort(
                                        userProvider.userApp.token.toString());
                                  },
                                  selectedActionNotifier:
                                      _selectedActionNotifier,
                                ),
                                SizedBox(width: 8),
                                MyActionButton(
                                  label: 'Pending',
                                  selectedColor: Colors.yellow,
                                  onPressed: () {
                                    // Handle Pending action
                                    _selectedActionNotifier.value = 'pending';
                                    setState(() {});
                                    getDatAllShort(
                                        userProvider.userApp.token.toString());
                                  },
                                  selectedActionNotifier:
                                      _selectedActionNotifier,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      // Or use a SizedBox with a specific height if you prefer
                      child: dataB.isLoading == true
                          ? Center(
                              child: Container(
                                  height: 100,
                                  width: 100,
                                  child: CircularProgressIndicator()))
                          : Directionality(
                              textDirection: TextDirection.rtl,
                              child: GridView.builder(
                                gridDelegate:
                                    SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent:
                                      responsiveWidth, // 4 items per row
                                  childAspectRatio: responsiveWidth /
                                      responsiveHeight, // Maintain aspect ratio
                                  mainAxisSpacing:
                                      16, // Adjust spacing between rows as needed
                                  crossAxisSpacing:
                                      16, // Adjust spacing between columns as needed
                                ),
                                itemCount: _myLReelsInCoreMainModel
                                    .length, // +1 for the "add" button
                                itemBuilder: (context, index) {
                                  final dataIndex =
                                      index; //- 1; // Adjust index for data access
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          // indexSelect = dataIndex;
                                          // setState(() {});
                                          final selectedIndexCoreToReviweProvider =
                                              Provider.of<
                                                      SelectedIndexCoreToReviweProvider>(
                                                  context,
                                                  listen: false);
                                          selectedIndexCoreToReviweProvider
                                              .setSelectedIndexPV(
                                                  index,
                                                  _myLReelsInCoreMainModel
                                                      .length);
                                        },
                                        child: Container(
                                          height: responsiveHeight - 32,
                                          width: responsiveWidth - 32,
                                          decoration: BoxDecoration(
                                            color: Colors.grey,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            image: DecorationImage(
                                              image: _myLReelsInCoreMainModel[dataIndex]
                                                          .ListMedia!
                                                          .indexWhere((Felement) =>
                                                              Felement.ViewerType.toString() ==
                                                              'Image') >=
                                                      0
                                                  ? _myLReelsInCoreMainModel[dataIndex]
                                                              .ListMedia!
                                                              .firstWhere(
                                                                  (Felement) =>
                                                                      Felement.ViewerType.toString() ==
                                                                      'Image')
                                                              .AddEditMode ==
                                                          2
                                                      ? NetworkImage(
                                                          '${firebaseUploadPublicUrl(_myLReelsInCoreMainModel[dataIndex].ListMedia!.firstWhere((Felement) => Felement.ViewerType.toString() == 'Image').MediaPath!.filename.toString())}',
                                                          headers: {
                                                            'Content-Type':
                                                                'application/json; charset=UTF-8',
                                                            'x-auth-token':
                                                                userProvider
                                                                    .userApp
                                                                    .token
                                                                    .toString(),
                                                          },
                                                        )
                                                      : AssetImage(_myLReelsInCoreMainModel[dataIndex]
                                                          .ListMedia!
                                                          .firstWhere((Felement) =>
                                                              Felement.ViewerType
                                                                  .toString() ==
                                                              'Image')
                                                          .photoF!
                                                          .path
                                                          .toString())
                                                  : AssetImage(
                                                      'assets/juhacarimg/car.png'),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                      selectedIndexProvider.selectedIndexRS ==
                                              dataIndex
                                          ? SizedBox(
                                              height: 10,
                                              width: responsiveWidth - 14,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Navigator.of(context)
                                                          .push(
                                                              MaterialPageRoute(
                                                        builder: (context) =>
                                                            Vertical_Viewer_Reels(
                                                          lcoreMainModel:
                                                              _myLReelsInCoreMainModel
                                                                  .toList(),
                                                          startIndex: dataIndex,
                                                        ),
                                                      ));
                                                    },
                                                    child: Container(
                                                      width: (responsiveWidth -
                                                              14) /
                                                          2,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(0),
                                                        child: Icon(Icons
                                                            .remove_red_eye_outlined),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width:
                                                        (responsiveWidth - 14) /
                                                            2,
                                                    child: _buildPopupMenu(
                                                        context,
                                                        _myLReelsInCoreMainModel[
                                                            dataIndex],
                                                        dataIndex),
                                                  ),
                                                ],
                                              ),
                                            )
                                          : SizedBox.shrink(),
                                    ],
                                  );
                                },
                              ),
                            ),
                    ),
                  ],
                )),
          ],
        );
      });
    });
  }

  Widget showNoData() {
    setState(() {
      haveReels = 2;
    });

    return Center(child: Text('No data available'));
  }

  Widget _buildPopupMenu(
      BuildContext context, CoreMainModel coreMainModel, int dataIndex) {
    return PopupMenuButton<String>(
      padding: const EdgeInsets.all(0),
      icon: Icon(Icons.more_horiz),
      onSelected: (String value) {
        if (value == 'Edit') {
          AddRLSFunServicesG(context, 2, coreMainModel, false);
        } else if (value == 'Delete') {
          _showDeleteDialog(context, dataIndex);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
          _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
        ];
      },
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
      String value, IconData icon, String text) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(text),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, int dataIndex) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف المادة'),
            content: Text('هل انت متاكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('تراجع'),
              ),
              TextButton(
                onPressed: () {
                  GRefreshWidget_provider gRefreshWidget_providerProv =
                      Provider.of<GRefreshWidget_provider>(context,
                          listen: false);
                  gRefreshWidget_providerProv.removeItem(
                      context, true, dataIndex);
                },
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }
}
