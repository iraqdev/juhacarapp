import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as Fintil;
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/DetailsAskItemPageDir/DetailsAskItemPage.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemWithListConversations/ItemWithListConversationsPage.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class TopItem_Ask_View extends StatelessWidget {

  final String role;
  final String idUSer;
  final String imagePath;
  final String token;
  final CoreMainModel coreMainModel;

  final GSpecialLocalDataProvider gSpecialLocalDataProvider;

  final String titleValueProperty;
  final String titleDepartment;
  final String titleCategory;

  TopItem_Ask_View({
    required this.role,
    required this.idUSer,
    required this.imagePath,
    required this.token,
    required this.coreMainModel,
    required this.gSpecialLocalDataProvider,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => DetailsAskItemPage(
            key: key,
            IsStore: '',// IsStore,
            role:role,
            idUSer:idUSer,
            coreMainModel: coreMainModel,
            index: 0,//index,

            token: token,
            imagePath: imagePath.toString(),
            gSpecialLocalDataProvider: gSpecialLocalDataProvider,
            titleValueProperty:titleValueProperty,
            titleDepartment: titleDepartment,
            titleCategory: titleCategory,
          ),
        ));
      },
      child: Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  blurRadius: 24,
                  offset: const Offset(1, 6),
                  color: Colors.black.withOpacity(0.1))
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.all(5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [

                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.4,
                        child: Text(
                          Fintil.DateFormat.yMMMMEEEEd()
                              .format(coreMainModel.DateCreated!),
                          textDirection: TextDirection.rtl,
                          maxLines: 1,
                          overflow: TextOverflow.fade,
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Text(
                      //   "Asker",
                      //   style: TextStyle(color: Colors.orange),
                      // ),
                      // SizedBox(
                      //   width: 10,
                      // ),
                      Text(coreMainModel.UserName.toString(),
                          overflow: TextOverflow.fade, maxLines: 1),
                      SizedBox(
                        width: 10,
                      ),

                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 20,
                        backgroundImage:
                        (coreMainModel.UserImg!= null && coreMainModel.UserImg!.filename.toString().isNotEmpty)
                            ? Image.network(
                                //userApp.urlImageAvatar!['filename'].toString()
                                // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
                                '$imageload${coreMainModel.UserImg!.filename.toString().toString()}',
                                loadingBuilder: (BuildContext context,
                                    Widget child,
                                    ImageChunkEvent? loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value: loadingProgress.expectedTotalBytes !=
                                              null
                                          ? loadingProgress
                                                  .cumulativeBytesLoaded /
                                              loadingProgress.expectedTotalBytes!
                                          : null,
                                    ),
                                  );
                                },
                                fit: BoxFit.fitHeight,
                                errorBuilder: (context, exception, stackTrack) =>
                                    Icon(
                                  Icons.error,
                                  size: 32,
                                ),
                                height: 114,
                                width: 114,
                                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                headers: {
                                  'Content-Type':
                                      'application/json; charset=UTF-8',
                                  'x-auth-token':  token.toString(),
                                },
                              ).image
                            : Image.asset("assets/icons/gallery.png").image,
                      )
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              child:   Text(
                coreMainModel.Title.toString(),
                textDirection: TextDirection.rtl,
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              child: const Text(
                "التفاصيل",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child:   Text(
                "${titleDepartment}",
                style: TextStyle(color: Colors.blue, fontSize: 16),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              child:   Text(
                titleValueProperty.toString(),
                textDirection: TextDirection.rtl,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.blue, fontSize: 16),
              ),
            ),

          ],
        ),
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
          // _buildPopupMenu(context),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                coreMainModel.StoreName.toString(),
                textDirection: TextDirection.rtl,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                    fontSize: 14),
              ),
            ],
          )
        ],
      ),
    );
  }



  PopupMenuItem<String> _buildPopupMenuItem( String value, IconData icon, String text) {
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
                    itsComeFromDetails:false, coreMainModel: coreMainModel, startIndex: 0),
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
            color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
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
            fontSize: 16,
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
            fontSize: 16,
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
              coreMainModel.ShowPrice.toString() == 'private'
                  ? 'السعر خاص'
                  : coreMainModel.PriceVal.toString(),
              textDirection: TextDirection.rtl,
              style: TextStyle(
                  color: ColorsConstant.appRed,
                  fontSize: 26,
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

  Widget _buildStats(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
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

          // _buildCloudContainer(context),
        ],
      ),
    );
  }

  Widget _buildStatContainer(BuildContext context, String text, String asset, Color color, Function onTap) {
    return Expanded(
      child: InkWell(
        onTap: () => onTap(),
        child: Container(
          // width: MediaQuery.of(context).size.width * 0.20,
          height: 40,
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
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
                          color: Colors.black,
                          fontSize: 16,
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
//                 TopItem_Ask_View(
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
