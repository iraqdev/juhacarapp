import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/FunServices/AddRLSFunServicesG.dart';
import 'package:juhacar/FunServices/CentralGetCOREWithTypeFilter.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/MediaViewGeneral/Vertical_Viewer_Reels_General.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Reels.dart';
import 'package:juhacar/provider/GRefreshWidget_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/model/reel_video_model.dart';
import 'package:juhacar/ramiwork/screen/reels/reel_screen.dart';
import 'package:provider/provider.dart';

class ShortVideos extends StatefulWidget {
  final String DepartmentId;
  final String CategoryId;
  const ShortVideos(
      {Key? key, required this.DepartmentId, required this.CategoryId})
      : super(key: key);

  @override
  _ShortVideosState createState() => _ShortVideosState();
}

class _ShortVideosState
    extends State<ShortVideos> //with AutomaticKeepAliveClientMixin
{
  // @override
  // bool get wantKeepAlive => true;

  int haveReels = 0;
  @override
  void initState() {
    super.initState();
    MyUsersApp_Provider userProvider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataShort(userProvider.userApp.token.toString());
  }

  @override
  void didUpdateWidget(covariant ShortVideos oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if DepartmentId or CategoryId has changed
    if (widget.DepartmentId != oldWidget.DepartmentId ||
        widget.CategoryId != oldWidget.CategoryId) {
      MyUsersApp_Provider userProvider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);
      getDataShort(userProvider.userApp.token
          .toString()); // Fetch new data when props change
    }
  }

  Future<void> getDataShort(String token) async {
    GRefreshWidget_provider gRefreshWidget_providerProv =
        Provider.of<GRefreshWidget_provider>(context, listen: false);
    gRefreshWidget_providerProv.get_lReelsInCoreMainModel(
        token, 0, 30, widget.DepartmentId, widget.CategoryId);
  }

  @override
  Widget build(BuildContext context) {
    // super.build(context);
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
    return Consumer<GRefreshWidget_provider>(builder: (context, dataP, child) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: SizedBox(
              height: 1,
            ),
          ),
          // data.lReelsInCoreMainModel.length>0?
          // Container(
          //   margin: const EdgeInsets.only(left: 14, right: 14, top: 10),
          //   child:
          //   Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       data.lReelsInCoreMainModel.length>5?
          //       GestureDetector(
          //         onTap:(){
          //
          //         },
          //         child: Text(
          //           "عرض الكل",
          //           style: TextStyle(
          //               decoration: TextDecoration.underline,
          //               color: ColorsConstant.appBlue,
          //               fontSize: 12,
          //               fontWeight: FontWeight.bold),
          //         ),
          //       ):SizedBox.shrink(),
          //       // Row(
          //       //   children: [
          //       //     const Text(
          //       //       'المقاطع القصيرة',
          //       //       style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          //       //     ),
          //       //     Container(
          //       //       margin: const EdgeInsets.all(5),
          //       //       height: 20,
          //       //       width: 20,
          //       //       child: SvgPicture.asset(ImageLinksConstant.videoPlay,
          //       //           fit: BoxFit.fitWidth),
          //       //     ),
          //       //   ],
          //       // )
          //     ],
          //   ),
          // )
          // :
          // SizedBox.shrink(),
          // data.lReelsInCoreMainModel.length>0?

          Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              padding: const EdgeInsets.only(right: 15),
              height: responsiveHeight,
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: dataP.lReelsInCoreMainModel.length + 1,
                itemBuilder: (context, index) {
                  return index == 0
                      ? GestureDetector(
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
                            margin: const EdgeInsets.all(5),
                            // margin: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Color(0xFFE8F4FE),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                                child: SvgPicture.asset(
                                    ImageLinksConstant.addcircle)),
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  Vertical_Viewer_Reels_Genera(
                                // lcoreMainModel: data.lReelsInCoreMainModel,
                                DepartmentId: widget.DepartmentId,
                                CategoryId: widget.CategoryId,
                                startIndex: index - 1,
                              ),
                            ));
                          },
                          child: Container(
                            height: responsiveHeight,
                            width: responsiveWidth,
                            margin: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: NetworkImage(
                                  '${firebaseUploadPublicUrl(dataP.lReelsInCoreMainModel[index - 1].ListMedia!.firstWhere((Felement) => Felement.ViewerType.toString() == 'Image').MediaPath!.filename.toString())}', // Ensure 'url' or relevant property is used correctly here.
                                  headers: {
                                    'Content-Type':
                                        'application/json; charset=UTF-8',
                                    'x-auth-token':
                                        userProvider.userApp.token.toString(),
                                  },
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                },
              ),
            ),
          )
          //:
          // SizedBox.shrink(),
        ],
      );
    });
  }

  Widget showNoData() {
    setState(() {
      haveReels = 2;
    });

    return Center(child: Text('No data available'));
  }
}
