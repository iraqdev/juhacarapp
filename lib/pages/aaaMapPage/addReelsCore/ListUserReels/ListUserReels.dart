import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Reels.dart';
import 'package:juhacar/provider/CountAllTypeProvider.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/model/reel_video_model.dart';
import 'package:juhacar/ramiwork/screen/reels/reel_screen.dart';
import 'package:provider/provider.dart';

class Listuserreels extends StatefulWidget {
  const Listuserreels({super.key});

  @override
  State<Listuserreels> createState() => _ListuserreelsState();
}

class _ListuserreelsState extends State<Listuserreels>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  int indexSelect = 0;
  int haveReels = 0;
  late MyUsersApp_Provider userProvider;
  @override
  void initState() {
    super.initState();
    userProvider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataMyShort(userProvider.userApp.token.toString());
  }

  Future<void> getDataMyShort(String token) async {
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
    SearchDynModel sdm2 = addToTextExpr(
      nameF: nameF,
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: idOwnerUser,
      opr2: '',
      valueF2: '',
    );

    textExpr
        .removeWhere((element) => element.nameF == CoreMainModel.JustReelFN());
    textExpr.removeWhere((element) => element.nameF == nameF);
    print(sdm1);
    print(sdm2);

    textExpr.add(sdm1);
    textExpr.add(sdm2);
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    gRefreshWidget_providerProv.get_MylReelsInCoreMainModel(
        token, 0, 30, textExpr);
    // gRefreshWidget_providerProv.get_lReelsInCoreMainModel(myUsersApp_Provider.userApp.token.toString(), 0, 30);
    // futureShortVideosData = CentralGetCOREWithTypeFilter().getShortsData(userProvider.userApp.token.toString());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    // الحصول على أبعاد الشاشة
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    // تحديد نسبة معينة من أبعاد الشاشة للحفاظ على نسبة العرض إلى الارتفاع
    double responsiveHeight =
        screenHeight * 0.3; // على سبيل المثال: 30% من ارتفاع الشاشة
    double responsiveWidth =
        screenWidth * 0.2; // على سبيل المثال: 20% من عرض الشاشة

    // الحفاظ على نفس نسبة العرض إلى الارتفاع
    double aspectRatio = 121 / 216;
    if (responsiveWidth / responsiveHeight > aspectRatio) {
      responsiveWidth = responsiveHeight * aspectRatio;
    } else {
      responsiveHeight = responsiveWidth / aspectRatio;
    }

    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    /*
    data.lReelsInCoreMainModel.length==0?
                   Center(child: SizedBox.shrink()):

     */
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          const Text(
            " رييلز",
            style: TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: () {
              GRefreshWidget_provider gRefreshWidget_providerProv =
                  Provider.of<GRefreshWidget_provider>(context, listen: false);

              gRefreshWidget_providerProv.get_lReelsInCoreMainModel(
                  userProvider.userApp.token.toString(), 0, 30);
              Navigator.of(context).pop();
            },
            icon: const Icon(
              Icons.arrow_forward,
              size: 30,
            ),
            color: Colors.black,
          ),
        ],
      ),
      body: Consumer<GRefreshWidget_provider>(builder: (context, dataB, child) {
        List<CoreMainModel> _MyLReelsInCoreMainModel =
            dataB.myLReelsInCoreMainModel.toList();
        _MyLReelsInCoreMainModel.forEach((action) {
          print('action.');
          print(action.AddEditMode);
        });
        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _MyLReelsInCoreMainModel.length > 0
                ? Container(
                    margin: const EdgeInsets.only(left: 14, right: 14, top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // _MyLReelsInCoreMainModel.length>5?
                        // Text(
                        //   "عرض الكل",
                        //   style: TextStyle(
                        //       decoration: TextDecoration.underline,
                        //       color: ColorsConstant.appBlue,
                        //       fontSize: 12,
                        //       fontWeight: FontWeight.bold),
                        // ):SizedBox.shrink(),
                        Row(
                          children: [
                            const Text(
                              ' المقاطع القصيرة الخاصة بك',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12),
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
                        )
                      ],
                    ),
                  )
                : SizedBox.shrink(),
            // _MyLReelsInCoreMainModel.length>0?

            // Expanded(
            //   child: Directionality(
            //     textDirection: TextDirection.rtl,
            //     child:
            //     Wrap(
            //       spacing: 5, // Adjust spacing between items as needed
            //       runSpacing: 5, // Adjust spacing between rows as needed
            //       children: List.generate(
            //
            //         _MyLReelsInCoreMainModel.length+1,
            //             (index) =>
            //
            //             index==0?
            //         GestureDetector(
            //               onTap: () {
            //                 print('add');
            //                 CoreMainModel coreMainModel = new CoreMainModel.fromMap(CoreMainModel.staticToJsonID());
            //                 coreMainModel.JustReel=true;
            //                 AddRLSFunServicesG(context,1,coreMainModel,false);
            //               },
            //               child:
            //               Container(
            //                 height: responsiveHeight,
            //                 width: responsiveWidth,
            //                 margin: const EdgeInsets.all(5),
            //                 decoration: BoxDecoration(
            //                   color: Color(0xFFE8F4FE),
            //                   borderRadius: BorderRadius.circular(10),
            //
            //                 ),
            //                 child: Center(child: SvgPicture.asset(ImageLinksConstant.addcircle),),
            //               ),
            //             )
            //                 :
            //
            //      Container(
            //
            //          width: responsiveWidth,
            //        child:
            //        Column(
            //          mainAxisAlignment: MainAxisAlignment.start,
            //          children: [
            //            GestureDetector(
            //                 onTap: () {
            //                   indexSelect=index-1;
            //                     setState(() {
            //
            //                     });
            //                 },
            //                 child: Container(
            //                   height: responsiveHeight,
            //                   width: responsiveWidth,
            //                   // margin: const EdgeInsets.all(5),
            //                   decoration: BoxDecoration(
            //                     color: Colors.grey,
            //                     borderRadius: BorderRadius.circular(10),
            //                     image: DecorationImage(
            //                       image: NetworkImage(
            //                         '${firebaseUploadPublicUrl(_MyLReelsInCoreMainModel![index-1].ListMedia!.firstWhere((Felement) => Felement.ViewerType.toString() == 'Image').MediaPath!.filename.toString())}',
            //                         headers: {
            //                           'Content-Type': 'application/json; charset=UTF-8',
            //                           'x-auth-token': userProvider.userApp.token.toString(),
            //                         },
            //                       ),
            //                       fit: BoxFit.cover,
            //                     ),
            //                   ),
            //                 ),
            //               ),
            //            indexSelect==index-1?
            //            SizedBox(
            //              height:  20,
            //              width: responsiveWidth,
            //              child:Row(
            //                mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                children: [
            //
            //                  GestureDetector(
            //                    onTap:(){
            //                      Navigator.of(context).push(MaterialPageRoute(
            //                        builder: (context) => Vertical_Viewer_Reels(
            //                          lcoreMainModel: _MyLReelsInCoreMainModel,
            //                          startIndex: index-1,
            //                        ),
            //                      ));
            //                    },child: Container(
            //                    width:responsiveWidth/2 ,
            //                      child: Padding(
            //                      padding : const EdgeInsets.all(0),
            //                        child: Icon(Icons.remove_red_eye_outlined),
            //                      ),
            //                    )),
            //                  Container(
            //                      width:responsiveWidth/2 ,
            //                      child: _buildPopupMenu(context))
            //                //  Icon(Icons.remove,color: Colors.red,)
            //
            //                ],)
            //            )
            //                :
            //                SizedBox.shrink()
            //          ],
            //        ),
            //      ),
            //
            //       ),
            //     ),
            //   ),
            // )

            //     :
            // SizedBox.shrink(),

            //-----

            Expanded(
              // Or use a SizedBox with a specific height if you prefer
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4, // 4 items per row
                    childAspectRatio: responsiveWidth /
                        responsiveHeight, // Maintain aspect ratio
                    mainAxisSpacing: 5, // Adjust spacing between rows as needed
                    crossAxisSpacing:
                        2, // Adjust spacing between columns as needed
                  ),
                  itemCount: _MyLReelsInCoreMainModel.length +
                      1, // +1 for the "add" button
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      // "Add" button
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              print('add');
                              CoreMainModel coreMainModel =
                                  new CoreMainModel.fromMap(
                                      CoreMainModel.staticToJsonID());
                              coreMainModel.JustReel = true;
                              AddRLSFunServicesG(
                                  context, 1, coreMainModel, false);
                            },
                            child: Container(
                              height: responsiveHeight,
                              width: responsiveWidth,
                              // margin: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Color(0xFFE8F4FE),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                  child: SvgPicture.asset(
                                      ImageLinksConstant.addcircle)),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                            width: responsiveWidth,
                          )
                        ],
                      );
                    } else {
                      // Image item
                      final dataIndex =
                          index - 1; // Adjust index for data access
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                              onTap: () {
                                indexSelect = dataIndex;
                                setState(() {});
                              },
                              child: Stack(
                                children: [
                                  Container(
                                    height: responsiveHeight,
                                    width: responsiveWidth,
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        image: _MyLReelsInCoreMainModel[dataIndex]
                                                    .ListMedia!
                                                    .indexWhere((Felement) =>
                                                        Felement.ViewerType.toString() ==
                                                        'Image') >=
                                                0
                                            ? _MyLReelsInCoreMainModel[dataIndex]
                                                        .ListMedia!
                                                        .firstWhere((Felement) =>
                                                            Felement.ViewerType
                                                                .toString() ==
                                                            'Image')
                                                        .AddEditMode ==
                                                    2
                                                ? NetworkImage(
                                                    '${firebaseUploadPublicUrl(_MyLReelsInCoreMainModel[dataIndex].ListMedia!.firstWhere((Felement) => Felement.ViewerType.toString() == 'Image').MediaPath!.filename.toString())}',
                                                    headers: {
                                                      'Content-Type':
                                                          'application/json; charset=UTF-8',
                                                      'x-auth-token':
                                                          userProvider
                                                              .userApp.token
                                                              .toString(),
                                                    },
                                                  )
                                                : AssetImage(_MyLReelsInCoreMainModel[dataIndex]
                                                    .ListMedia!
                                                    .firstWhere((Felement) =>
                                                        Felement.ViewerType.toString() ==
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
                                  // الشريط الجانبي لعرض الحالة
                                  Positioned(
                                    top: MediaQuery.of(context).size.height *
                                        0.016, // 2% of screen height from top
                                    left: -MediaQuery.of(context).size.width *
                                        0.01,
                                    child: Transform.rotate(
                                      angle: -pi /
                                          3, // زاوية الميل (يمكنك تعديلها حسب الرغبة)
                                      child: Container(
                                        // padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                        decoration: BoxDecoration(
                                          color: _MyLReelsInCoreMainModel[
                                                          dataIndex]
                                                      .ActionBackOffice
                                                      .toString() ==
                                                  'accept'
                                              ? Colors.green.withOpacity(0.6)
                                              : _MyLReelsInCoreMainModel[
                                                              dataIndex]
                                                          .ActionBackOffice
                                                          .toString() ==
                                                      'pending'
                                                  ? Colors.amber
                                                      .withOpacity(0.6)
                                                  : Colors.redAccent
                                                      .withOpacity(0.6),
                                          // Colors.black.withOpacity(0.6),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          _MyLReelsInCoreMainModel[dataIndex]
                                              .ActionBackOffice
                                              .toString()
                                              .toUpperCase(),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                          indexSelect == dataIndex
                              ? SizedBox(
                                  height: 20,
                                  width: responsiveWidth,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.of(context)
                                              .push(MaterialPageRoute(
                                            builder: (context) =>
                                                Vertical_Viewer_Reels(
                                              lcoreMainModel:
                                                  _MyLReelsInCoreMainModel
                                                      .toList(),
                                              startIndex: dataIndex,
                                            ),
                                          ));
                                        },
                                        child: Container(
                                          width: responsiveWidth / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.all(0),
                                            child: Icon(
                                                Icons.remove_red_eye_outlined),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: responsiveWidth / 2,
                                        child: _buildPopupMenu(
                                            context,
                                            _MyLReelsInCoreMainModel[dataIndex],
                                            dataIndex),
                                      ),
                                    ],
                                  ),
                                )
                              : SizedBox.shrink(),
                        ],
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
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
                  Provider.of<CountAllTypeProvider>(context, listen: false)
                      .addRemoveReels(context, -1);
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
