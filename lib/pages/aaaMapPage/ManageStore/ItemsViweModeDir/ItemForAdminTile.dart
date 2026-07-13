import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as Fintil;
import 'package:juhacar/FunServices/AddADSFunServicesG.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';

class ItemForAdminTile extends StatelessWidget {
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
  ItemForAdminTile({
    required this.coreMainModel,
    required this.index,
    required this.onRemove,
    required this.gSpecialLocalDataProvider,
    required this.imagePath,
    required this.token,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    this.key, // Adding the key parameter
  }) : super(key: key); // Pass the key to the super constructor

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.51,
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
          _buildImageSection(context),
          _buildTitle(),
          _buildSubtitle(),
          _buildCategoryDepartment(),
          _buildPrice(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPopupMenu(context),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                coreMainModel.StoreName.toString(),
                textDirection: TextDirection.rtl,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              Text(
                Fintil.DateFormat.yMMMMEEEEd()
                        .format(coreMainModel.DateCreated!) +
                    ' | ' +
                    coreMainModel.Index.toString(),
                textDirection: TextDirection.rtl,
                style: TextStyle(
                    color: ColorsConstant.graniteGray2,
                    height: 1.2,
                    fontSize: 12),
              ),
            ],
          )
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

  Widget _buildImageSection(BuildContext context) {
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
              '${firebaseUploadPublicUrl(imagePath.toString())}',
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
        //_buildStatsShow
        Positioned(
          top: 10,
          left: 10,
          child: _buildStatsShow(context),
        )
      ],
    );
  }

  Widget _buildTitle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.centerRight,
      child: Text(
        coreMainModel.Title.toString(),
        style: TextStyle(
            color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold),
      ),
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
              coreMainModel.ShowPrice.toString() == 'private'
                  ? 'السعر خاص'
                  : coreMainModel.PriceVal.toString(),
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  color: ColorsConstant.appRed,
                  fontSize: 12,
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
              context,
              coreMainModel.Status_Show.toString() == 'online'
                  ? 'مرئي'
                  : 'مخفي',
              coreMainModel.Status_Show.toString() == 'online'
                  ? ImageLinksConstant.online
                  : ImageLinksConstant.draft,
              Colors.green,
              () {}),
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
      Color color, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        // width: MediaQuery.of(context).size.width * 0.20,
        width: 68,
        height: 40,
        margin: const EdgeInsets.all(5),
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
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildSettings(BuildContext context,) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     children: [
  //       _buildSettingsButton(context,'مراسلة', coreMainModel.Number_Conversations.toString(), ImageLinksConstant.messageIcon, ColorsConstant.appBlue),
  //       _buildSettingsButton(context,'اعدادات', '', ImageLinksConstant.settingSlidersIcon, ColorsConstant.appGreen),
  //     ],
  //   );
  // }

  // Widget _buildSettingsButton(BuildContext context,String text, String count, String asset, Color color) {
  //   return Container(
  //     width: MediaQuery.of(context).size.width * 0.45,
  //     height: 40,
  //     margin: const EdgeInsets.all(5),
  //     decoration: BoxDecoration(
  //       color: color,
  //       borderRadius: BorderRadius.circular(10),
  //     ),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         Text(" $count $text ", style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white, fontSize: 15)),
  //         Padding(
  //           padding: const EdgeInsets.all(4),
  //           child: SvgPicture.asset(
  //             asset,
  //             fit: BoxFit.fitHeight,
  //             height: 20,
  //             width: 20,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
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
//                 ItemForAdminTile(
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


