import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/FunServices/ArabicDateView.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/PopupMenuGeneral.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/StatisticsPage.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/PostDetailsScreen.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/widgets/LikeWidget.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/post_details_view_mode/widgets/contactWid.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class ItemForuserTile extends StatelessWidget {
  final MyUsersApp_Provider myUsersApp_Provider;
  final CoreMainModel coreMainModel;
  final int index;
  final VoidCallback onRemove;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final String imagePath;
  final String token;
  final String titleValueProperty;
  final String titleDepartment;
  final String titleCategory;

  final Key? key;

  ItemForuserTile({
    required this.coreMainModel,
    required this.index,
    required this.onRemove,
    required this.gSpecialLocalDataProvider,
    required this.imagePath,
    required this.token,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    required this.myUsersApp_Provider,
    this.key, // Adding the key parameter
  }) : super(key: key); // Pass the key to the super constructor

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //open core core
        incrementViews(coreMainModel.id.toString(), context);

        if (myUsersApp_Provider.userApp.role.toString() == 'user' ||
            myUsersApp_Provider.userApp.role.toString() == 'store') {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => PostDetailsScreen(
              CoreId: coreMainModel.id.toString(),
            ),
          ));
        } else {
          //هذا علمود الادمن
          print(coreMainModel.id.toString());
          // print('after M');
          // SelectedIndexCoreToReviweProvider selectedIndexCoreToReviweProvider =   Provider.of<SelectedIndexCoreToReviweProvider>(context, listen: false);
          // selectedIndexCoreToReviweProvider.setSelectedIndexPVWitToMain(0,0);
          GeneralProvider_provider generalProvider_provider =
              Provider.of<GeneralProvider_provider>(context, listen: false);
          generalProvider_provider.setCoreMainModel(coreMainModel);
        }
      },
      child: Container(
        // height: MediaQuery.of(context).size.height * 0.49,
        width: MediaQuery.of(context).size.width * 0.98,
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildHeader(context),
            _buildMEdiaOfCoreSection(context),
            _buildTitle(),
            _buildSubtitle(),
            _buildCategoryDepartment(),
            _buildPrice(context),

            // Divider(),
            //myUsersApp_Provider.userApp.role.toString(),myUsersApp_Provider.userApp.id.toString(),myUsersApp_Provider.userApp.StoreID.toString(),coreMainModel.UserId.toString(),coreMainModel.StoreId.toString())
            if (checkOwner.checkOwnerByIDForCore(
                    myUsersApp_Provider.userApp, coreMainModel) &&
                coreMainModel.ActionBackOffice.toString() == 'reject') //
              _buildStatusOfBackOffice(context),
            SizedBox(
              height: 8,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    // bool showAction=false;
    // String role = myUsersApp_Provider.userApp.role.toString();
    // String idOwnerUser = role=='store'? myUsersApp_Provider.userApp.StoreID.toString():myUsersApp_Provider.userApp.id.toString();
    // String idOwnerCore = role=='store'?coreMainModel.StoreId.toString():coreMainModel.UserId.toString();
    // if(idOwnerCore==idOwnerUser){
    //   showAction=true;
    // }
    String URlAvataOwner = '';
    String NameOwner = '';
    if (coreMainModel.UserId.toString().trim() ==
        coreMainModel.StoreId.toString().trim()) {
      URlAvataOwner = coreMainModel.UserImg!.filename.toString();
      NameOwner = coreMainModel.UserName.toString();
    } else {
      URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
      NameOwner = coreMainModel.StoreName.toString();
    }
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
              child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              checkOwner.checkOwnerByIDForCore(
                      myUsersApp_Provider.userApp, coreMainModel)
                  ? _buildPopupMenu(context)
                  : BuildPopupMenuForFeedBack(context, coreMainModel),
            ],
          )), //ShowAction

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  NameOwner,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                SizedBox(
                  height: 4,
                ),
                Text(
                  //Fintil.DateFormat.yMMMMEEEEd().format(coreMainModel.DateCreated!)
                  formatDate(coreMainModel.DateCreated!.toLocal()) +
                      ' | ' +
                      coreMainModel.Index.toString(),
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      color: ColorsConstant.graniteGray2,
                      height: 1.2,
                      fontSize: 11),
                ),
              ],
            ),
          ),
          // SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6),
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 28,
              backgroundImage: URlAvataOwner.isNotEmpty
                  ? Image.network(
                      //userApp.urlImageAvatar!['filename'].toString()
                      // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
                      '$imageload${URlAvataOwner.toString()}',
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
                      fit: BoxFit.fitHeight,
                      errorBuilder: (context, exception, stackTrack) => Icon(
                        Icons.error,
                        size: 32,
                      ),
                      height: 32,
                      width: 32,
                      // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                      headers: {
                        'Content-Type': 'application/json; charset=UTF-8',
                        'x-auth-token': token.toString(),
                      },
                    ).image
                  : Image.asset("assets/icons/gallery.png").image,
              child: URlAvataOwner.isEmpty
                  ? Icon(Icons.error,
                      size: 32) // Display an icon when image URL is empty
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (String value) {
        if (value == 'Edit') {
          AddADSFunServicesG(context, 2, coreMainModel, false);
        } else if (value == 'Delete') {
          _showDeleteDialog(context);
        } else if (value == 'report') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  CoreMainReportPage(coreMainModel: coreMainModel),
            ),
          );
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
          _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
          _buildPopupMenuItem('report', Icons.report_problem_outlined, 'تقرير'),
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

  void _showDeleteDialog(BuildContext context) {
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
                onPressed: onRemove,
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMEdiaOfCoreSection(BuildContext context) {
    return Stack(
      children: [
        Card(
          color: Colors.transparent,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(10),
              topLeft: Radius.circular(10),
            ),
            child: Image.network(
              '$imageload${imagePath.toString()}',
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
              fit: BoxFit.cover,
              errorBuilder: (context, exception, stackTrack) => Icon(
                Icons.error,
                size: 32,
              ),
              height: (MediaQuery.of(context).size.height * 0.55) / 2.2,
              width: double.infinity,
              headers: {
                'Content-Type': 'application/json; charset=UTF-8',
                'x-auth-token': token.toString(),
              },
            ),
          ),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => Vertical_Viewer_Media(
                    itsComeFromDetails: false,
                    coreMainModel: coreMainModel,
                    startIndex: 0),
              ));
            },
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.zoom_out_map_sharp, color: Colors.white),
            ),
          ),
        ),
        Positioned(
          top: 50,
          right: 10,
          child: Column(
            children: _buildMediaIcons(),
          ),
        ),
        checkOwner.checkOwnerByIDForCore(
                myUsersApp_Provider.userApp, coreMainModel)
            ? Positioned(
                top: 10,
                left: 10,
                child: _buildStatsShow(context),
              )
            : Positioned(
                bottom: 10, left: 10, child: _buildContactAction(context))

        //_buildContactAction
      ],
    );
  }

  Widget _buildTitle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.centerRight,
      child: ExpandableText(
          text: coreMainModel.Title.toString(),
          numberLine: 1,
          isExpanded: true,
          color: Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSubtitle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.centerRight,
      child: Text(
        titleValueProperty.toString(),
        textDirection: TextDirection.rtl,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        softWrap: false,
        style: TextStyle(
            color: ColorsConstant.graniteGray,
            fontSize: 12,
            fontWeight: FontWeight.normal),
      ),
    );
  }

  Widget _buildCategoryDepartment() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildTextContainer(titleCategory),
        Text('|'),
        _buildTextContainer(titleDepartment),
      ],
    );
  }

  Widget _buildTextContainer(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.centerRight,
      child: Text(
        text,
        textDirection: TextDirection.rtl,
        style: TextStyle(
            color: ColorsConstant.graniteGray,
            fontSize: 12,
            fontWeight: FontWeight.normal),
      ),
    );
  }

  Widget _buildPrice(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerRight,
            child: Text(
              coreMainModel.Governorate.toString(),
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  color: ColorsConstant.graniteGray,
                  fontSize: 12,
                  fontWeight: FontWeight.normal),
            ),
          ),
          Text('|'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerRight,
            child: Text(
              coreMainModel.PriceVal != null && coreMainModel.PriceVal! > 0
                  ? coreMainModel.ShowPrice.toString() == 'private'
                      ? 'السعر خاص'
                      : '${coreMainModel.PriceVal != null ? coreMainModel.PriceVal! > 0 ? coreMainModel.PriceVal!.toInt().toString() : '' : ''}' +
                          ' ' +
                          '${coreMainModel.currencyType.toString()}'
                  : 'السعر خاص',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  color: ColorsConstant.appRed,
                  fontSize: 13,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMediaIcons() {
    List<Widget> icons = [];

    if (coreMainModel.ListMedia!
        .where((element) => element.ViewerType == 'Panorama')
        .isNotEmpty) {
      icons.add(_buildMediaIcon(ImageLinksConstant.v360CamIcon, 'Panorama'));
    }

    if (coreMainModel.ListMedia!
        .where((element) => element.ViewerType == 'Reels')
        .isNotEmpty) {
      icons.add(_buildMediaIcon(ImageLinksConstant.videoPlay, 'Reels'));
    }

    if (coreMainModel.ListMedia!
        .where((element) => element.ViewerType == 'Video')
        .isNotEmpty) {
      icons.add(_buildMediaIcon(ImageLinksConstant.videoRecIcon, 'Video'));
    }

    icons.add(_buildMediaIcon(ImageLinksConstant.imagesIcon, 'Image'));

    return icons;
  }

  Widget _buildMediaIcon(String asset, String viewerType) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Container(
        width: 42,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: ColorsConstant.graniteGray.withOpacity(0.5),
            borderRadius: BorderRadius.circular(4)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(2),
              child: SvgPicture.asset(
                asset,
                color: Colors.white,
                fit: BoxFit.fitHeight,
                height: 14,
                width: 14,
              ),
            ),
            Text(
              coreMainModel.ListMedia!
                  .where((element) => element.ViewerType == viewerType)
                  .length
                  .toString(),
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusOfBackOffice(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          height: 25,
          width: MediaQuery.of(context).size.width,
          color: coreMainModel.ActionBackOffice.toString() == 'accept'
              ? Colors.green
              : coreMainModel.ActionBackOffice.toString() == 'pending'
                  ? Colors.amber
                  : Colors.redAccent,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  // coreMainModel.ActionBackOffice.toString().toUpperCase()
                  coreMainModel.ActionBackOffice.toString() == 'accept'
                      ? "مقبول"
                      : coreMainModel.ActionBackOffice.toString() == 'pending'
                          ? "قيد المراجعة"
                          : "مرفوض",
                ),
              ),
              Text(' : '),
              Text(coreMainModel.ActionBOMessage.toString()),
            ],
          ),
        ),
      ),
    );
  }

  String getStatusString() {
    String str = "";
    if (coreMainModel.Status_Show.toString() == 'online' &&
        coreMainModel.ActionBackOffice.toString() != 'reject') {
      str = 'مرئي';
    } else if (coreMainModel.Status_Show.toString() == 'draft') {
      str = 'مسودة';
    } else if (coreMainModel.Status_Show.toString() == 'expired') {
      str = "مُنقضٍ";
    } else if (coreMainModel.ActionBackOffice.toString() == 'reject') {
      str = 'مرفوض';
    }

    return str;
  }

  String getStatusAssest() {
    String str = "";
    if (coreMainModel.Status_Show.toString() == 'online' &&
        coreMainModel.ActionBackOffice.toString() != 'reject') {
      str = ImageLinksConstant.online;
    } else if (coreMainModel.Status_Show.toString() == 'draft') {
      str = ImageLinksConstant.draft;
    } else if (coreMainModel.Status_Show.toString() == 'expired') {
      str = ImageLinksConstant.expired;
    } else if (coreMainModel.ActionBackOffice.toString() == 'reject') {
      str = ImageLinksConstant.expired;
    }

    return str;
  }

  String getStatus_ShowForDialog() {
    String str = "";
    if (coreMainModel.Status_Show.toString() == 'online') {
      str = 'مرئي';
    } else if (coreMainModel.Status_Show.toString() == 'draft') {
      str = 'مسودة';
    } else if (coreMainModel.Status_Show.toString() == 'expired') {
      str = "مُنقضٍ";
    }

    return str;
  }

  String getActionBackOfficeForDialog() {
    String str = "";
    if (coreMainModel.ActionBackOffice.toString() == 'accept') {
      str = 'مقبول';
    } else if (coreMainModel.ActionBackOffice.toString() == 'pending') {
      str = 'قيد المراجعة';
    } else if (coreMainModel.ActionBackOffice.toString() == 'reject') {
      str = " مرفوض للاسباب الاتية ${coreMainModel.ActionBOMessage.toString()}";
    }

    return str;
  }

  String getStatus_ShowAssestForDialog() {
    String str = "";
    if (coreMainModel.Status_Show.toString() == 'online') {
      str = ImageLinksConstant.online;
    } else if (coreMainModel.Status_Show.toString() == 'draft') {
      str = ImageLinksConstant.draft;
    } else if (coreMainModel.Status_Show.toString() == 'expired') {
      str = ImageLinksConstant.expired;
    }

    return str;
  }

  String getActionBackOfficeAssestForDialog() {
    String str = "";
    if (coreMainModel.ActionBackOffice.toString() == 'accept') {
      str = ImageLinksConstant.online;
    } else if (coreMainModel.ActionBackOffice.toString() == 'pending') {
      str = ImageLinksConstant.draft;
    } else if (coreMainModel.ActionBackOffice.toString() == 'reject') {
      str = ImageLinksConstant.expired;
    }

    return str;
  }

  Widget _buildStatsShow(BuildContext context) {
    return Container(
      // width: 60,
      margin: const EdgeInsets.symmetric(horizontal: 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatContainer(context, coreMainModel.Number_Like.toString(),
              ImageLinksConstant.heartIcon, Colors.red, () {}),
          _buildStatContainer(context, coreMainModel.Number_Views.toString(),
              ImageLinksConstant.viewIcon, Colors.deepPurple, () {}),
          _buildStatContainer(
              context, getStatusString(), getStatusAssest(), Colors.green, () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Directionality(
                  textDirection: TextDirection.rtl,
                  child: AlertDialog(
                    title: const Text('تفاصيل الحالة'),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // حالة العرض
                        Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: SvgPicture.asset(
                                getStatus_ShowAssestForDialog(),
                                fit: BoxFit.fitHeight,
                                height: 20,
                                width: 20,
                              ),
                            ),
                            Text('الحالة: ${getStatus_ShowForDialog()}'),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // إجراء الخلفية
                        Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: SvgPicture.asset(
                                getActionBackOfficeAssestForDialog(),
                                fit: BoxFit.fitHeight,
                                height: 20,
                                width: 20,
                              ),
                            ),
                            // Text('الإجراء من الادارة: ${getActionBackOfficeForDialog()}'),
                            Expanded(
                              child: Text(
                                'الإجراء من الادارة: ${getActionBackOfficeForDialog()}',
                                style: TextStyle(color: Colors.black),
                                overflow: TextOverflow
                                    .ellipsis, // Handles text overflow gracefully
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    actions: <Widget>[
                      TextButton(
                        child: const Text('موافق'),
                        onPressed: () {
                          Navigator.of(context).pop(); // إغلاق الـ Dialog
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          }),
          _buildStatContainer(
              context,
              coreMainModel.Number_Conversations.toString(),
              ImageLinksConstant.messageIcon,
              ColorsConstant.appBlue, () {
            MyUsersApp_Provider userProviderTst =
                Provider.of<MyUsersApp_Provider>(context, listen: false);
            if (userProviderTst.userApp.id.toString().isEmpty) {
              navigateGeustUserToLoginOrCreateAccount(context);
            } else {
              ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
            }
          }),
          // _buildCloudContainer(context),
        ],
      ),
    );
  }

  Widget _buildStatContainer(BuildContext context, String text, String asset,
      Color CusColor, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        // width: MediaQuery.of(context).size.width * 0.20,
        width: 78,
        height: 40,
        margin: const EdgeInsets.all(2),
        // padding:const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: ColorsConstant.graniteGray.withOpacity(0.5),
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        // decoration: BoxDecoration(
        //   border: Border.all(color: Colors.grey),
        //   borderRadius: BorderRadius.circular(10),
        // ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Text(
                    text,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: SvgPicture.asset(
                asset,
                fit: BoxFit.fitHeight,
                height: 20,
                width: 20,
                // color: CusColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactAction(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Likewidget(coreMainModel: coreMainModel),
          ContactWid(
            coreMainModel: coreMainModel,
            parentWidth: 400,
          )
          // _buildContactActionContainer(context,1,coreMainModel.Phone_Contact.toString(), ImageLinksConstant.phoneIcon, Colors.green, () { }),
          //
          // // _buildContactActionContainer(context,coreMainModel.Number_Views.toString(), ImageLinksConstant.viewIcon, Colors.deepPurple, () { }),
          // // _buildContactActionContainer(context,coreMainModel.Status_Show.toString()=='online'?'مرئي':'مخفي',coreMainModel.Status_Show.toString()=='online'?ImageLinksConstant.online: ImageLinksConstant.offline, Colors.green, () { }),
          // _buildContactActionContainer(context,0,coreMainModel.Number_Conversations.toString(), ImageLinksConstant.messageIcon, ColorsConstant.appBlue, () {
          //   ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
          // }),
          // _buildCloudContainer(context),
        ],
      ),
    );
  }

  Widget _buildContactActionContainer(BuildContext context, int indexbunton,
      String textStr, String asset, Color color, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        // width: MediaQuery.of(context).size.width * 0.20,
        height: 46,
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: SvgPicture.asset(
                asset,
                fit: BoxFit.fitHeight,
                height: 40,
                width: 40,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
  // await basicInfo.updateDocFun(CoreMainModel.staticNameCollection(),coreMainModelFromData.id.toString(),coreMainModelFromData.toJsonWithoutElements(),myUsersApp_Provider.userApp.token.toString() ,context);
  // Future<void> incrementViews(String itemId,BuildContext context) async {
  //
  //   String colData = jsonEncode({'itemId': itemId});
  //   http.Response res = await http.post(
  //     Uri.parse(update_viewsCore),
  //     headers: {
  //       'Content-Type': 'application/json; charset=UTF-8',
  //       'x-auth-token': token,
  //     },
  //     body: colData,
  //   );
  //
  //
  //   // final url = Uri.parse(update_viewsCore);
  //   // final response = await http.post(url, body: {'itemId': itemId});
  //
  //   if (res.statusCode == 200) {
  //     // Successfully updated views
  //     print('update view');
  //
  //     final  socketService = Provider.of<SocketService>(context, listen: false);
  //     print('update');
  //     socketService.socket.emit('updateCoreForAll',
  //         //collection,doc,id,typeAct,typeOpj,sender
  //         {
  //           'collection':CoreMainModel.staticNameCollection(),
  //           'DateUpdate': DateTime.now().toIso8601String(),
  //           'doc': {'minused_Number_Views':1}, // Doc Id
  //           'id': itemId, // Room Id
  //           'typeAct': 'update',
  //           'typeOpj': CoreMainModel.staticNameCollection(),
  //           'sender':token,
  //         }
  //     );
  //
  //   } else {
  //     // Handle error
  //     print('not update update view');
  //   }
  // }

  Future<void> incrementViews(String itemId, BuildContext context) async {
    // Create a background task to handle the update.
    Future(() async {
      String colData = jsonEncode({'itemId': itemId});
      http.Response res = await http.post(
        Uri.parse(update_viewsCore),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );

      if (res.statusCode == 200) {
        // Successfully updated views
        print('update view');

        final socketService =
            Provider.of<SocketService>(context, listen: false);
        print('update');
        socketService.socket.emit('updateCoreForAll', {
          'collection': CoreMainModel.staticNameCollection(),
          'DateUpdate': DateTime.now().toIso8601String(),
          'doc': {'minused_Number_Views': 1}, // Doc Id
          'id': itemId, // Room Id
          'typeAct': 'update',
          'typeOpj': CoreMainModel.staticNameCollection(),
          'sender': token,
        });
      } else {
        // Handle error
        print('not update view');
      }
    });
  }
}













//
//
// class PostsForAdminListView extends StatefulWidget {
//   PostsForAdminListView({Key? key}) : super(key: key);
//
//   @override
//   _PostsForAdminListViewState createState() => _PostsForAdminListViewState();
// }
//
// class _PostsForAdminListViewState extends State<PostsForAdminListView> {
//   late Future<List<CoreMainModel>> _futureData;
//   List<CoreMainModel>? _localData =[];
//
//   @override
//   void initState() {
//     super.initState();
//     _futureData = CentralGetCOREWithTypeFilter().getCoreMainTable(context);
//   }
//   Future<void> getData() async{
//     _localData = await  CentralGetCOREWithTypeFilter().getCoreMainTable(context);
//   }
//
//   Future<void> _removeItem(int index) async {
//     CentralGetCOREWithTypeFilter centralGetCOREWithTypeFilter = new CentralGetCOREWithTypeFilter();
//
//     await centralGetCOREWithTypeFilter.deleteCoreMainModel(  _localData![index],  context);
//
//     setState(() {
//       _localData!.removeAt(index);
//     });
//     Navigator.of(context).pop();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<CoreMainModel>>(
//       future: _futureData,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return CircularProgressIndicator();
//         } else if (snapshot.hasError) {
//           return Text('Error: ${snapshot.error}');
//         } else {
//           if (_localData == null) {
//             _localData = snapshot.data;
//           }
//
//           return ListView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             padding: EdgeInsets.zero,
//             itemCount: _localData!.length,
//             itemBuilder: (context, index) =>
//                 ItemForuserTile(
//                   coreMainModel: _localData![index],
//                   index: index,
//                   onRemove: () => _removeItem(index),
//                 ),
//           );
//         }
//       },
//     );
//   }
// }


