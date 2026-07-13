import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/ArabicDateView.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/DetailsAskItemPageDir/DetailsAskItemPage.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';

class Item_Ask_View extends StatelessWidget {
  final String role;
  final String idUSer;
  final String IsStore;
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
  final UserApp userAppMain;
  Item_Ask_View({
    required this.role,
    required this.idUSer,
    required this.coreMainModel,
    required this.index,
    required this.onRemove,
    required this.gSpecialLocalDataProvider,
    required this.imagePath,
    required this.userAppMain,
    required this.token,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    required this.IsStore,
    this.key, // Adding the key parameter
  }) : super(key: key); //

  @override
  Widget build(BuildContext context) {
    ConvMessageModel convMessageModel = gSpecialLocalDataProvider
        .listLocalConvMessageModel
        .firstWhere((test) => test.CoreId.toString() == coreMainModel.id,
            orElse: () =>
                ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID()));
    print('convMessageModel.msg_Content');
    print(convMessageModel.msg_Content.toString());
    print(convMessageModel.id.toString());

    String URlAvataOwner = '';
    String NameOwner = '';
    String OwnerIdUser = coreMainModel.UserId.toString().trim();
    String OwnerIdStore = coreMainModel.StoreId.toString().trim();
    String goToStoreOrUser = '';
    if (coreMainModel.UserId.toString().trim() ==
        coreMainModel.StoreId.toString().trim()) {
      URlAvataOwner = coreMainModel.UserImg!.filename.toString();
      NameOwner = coreMainModel.UserName.toString();
      goToStoreOrUser = 'user';
    } else {
      URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
      NameOwner = coreMainModel.StoreName.toString();
      goToStoreOrUser = 'store';
    }
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => DetailsAskItemPage(
            key: key,
            IsStore: IsStore,
            role: role,
            idUSer: idUSer,
            coreMainModel: coreMainModel,
            index: index,
            userAppMain: userAppMain,
            token: token,
            imagePath: imagePath,
            gSpecialLocalDataProvider: gSpecialLocalDataProvider,
            titleValueProperty: titleValueProperty,
            titleDepartment: titleDepartment,
            titleCategory: titleCategory,
          ),
        ));
      },
      child: Container(
        height: coreMainModel.ListMedia!.length > 0 ? 428 : 166,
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
            _buildHeader(context),
            // Container(
            //   margin: const EdgeInsets.all(5),
            //
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.start,
            //         children: [
            //
            //             ((idUSer==coreMainModel.UserId.toString() )==true) || (((role.toString() == 'developer' || role.toString() == 'FullAdmin')))?
            //           _buildPopupMenu(context):
            //           SizedBox.shrink(),
            //           const SizedBox(
            //             width: 2,
            //           ),
            //           SizedBox(
            //             // width: MediaQuery.of(context).size.width * 0.4,
            //             child: Text(
            //               Fintil.DateFormat.yMMMMEEEEd()
            //                   .format(coreMainModel.DateCreated!),
            //               textDirection: TextDirection.rtl,
            //               maxLines: 1,
            //               overflow: TextOverflow.fade,
            //               style: TextStyle(color: Colors.grey, fontSize: 12),
            //             ),
            //           ),
            //         ],
            //       ),
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.end,
            //         children: [
            //           // Text(
            //           //   "Asker",
            //           //   style: TextStyle(color: Colors.orange),
            //           // ),
            //           // SizedBox(
            //           //   width: 10,
            //           // ),
            //           Text( NameOwner.toString(),
            //               overflow: TextOverflow.fade, maxLines: 1),
            //           SizedBox(
            //             width: 10,
            //           ),
            //
            //           CircleAvatar(
            //             backgroundColor: Colors.grey,
            //             radius: 20,
            //             backgroundImage:
            //             URlAvataOwner.isNotEmpty
            //                 ?
            //             Image.network(
            //                     //userApp.urlImageAvatar!['filename'].toString()
            //                     // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
            //                     '${firebaseUploadPublicUrl(URlAvataOwner.toString())}',
            //                     loadingBuilder: (BuildContext context,
            //                         Widget child,
            //                         ImageChunkEvent? loadingProgress) {
            //                       if (loadingProgress == null) {
            //                         return child;
            //                       }
            //                       return Center(
            //                         child: CircularProgressIndicator(
            //                           value: loadingProgress.expectedTotalBytes !=
            //                                   null
            //                               ? loadingProgress
            //                                       .cumulativeBytesLoaded /
            //                                   loadingProgress.expectedTotalBytes!
            //                               : null,
            //                         ),
            //                       );
            //                     },
            //                     fit: BoxFit.fitHeight,
            //                     errorBuilder: (context, exception, stackTrack) =>
            //                         Icon(
            //                       Icons.error,
            //                       size: 32,
            //                     ),
            //                     height: 114,
            //                     width: 114,
            //                     // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
            //                     headers: {
            //                       'Content-Type':
            //                           'application/json; charset=UTF-8',
            //                       'x-auth-token':  token.toString(),
            //                     },
            //                   ).image
            //                 : Image.asset("assets/icons/gallery.png").image,
            //             child: URlAvataOwner.isEmpty
            //                 ? Icon(Icons.error, size: 32) // Display an icon when image URL is empty
            //                 : null,
            //           )
            //         ],
            //       ),
            //     ],
            //   ),
            // ),

            coreMainModel.ListMedia!.length > 0
                ? _buildMEdiaOfAskSection(context)
                : SizedBox.shrink(),
            Container(
              margin: const EdgeInsets.all(10),
              child: Text(
                coreMainModel.Title.toString(),
                textDirection: TextDirection.rtl,
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
            ),
            // Container(
            //   margin: const EdgeInsets.all(10),
            //   child: const Text(
            //     "التفاصيل",
            //     style: TextStyle(color: Colors.black, fontSize: 14),
            //   ),
            // ),
            // Container(
            //   margin: const EdgeInsets.symmetric(horizontal: 10),
            //   child:   Text(
            //     "${titleDepartment}",
            //     style: TextStyle(color: Colors.blue, fontSize: 14),
            //   ),
            // ),
            // Container(
            //   margin: const EdgeInsets.all(10),
            //   child:   Text(
            //     titleValueProperty.toString(),
            //     textDirection: TextDirection.rtl,
            //     maxLines: 1,
            //     overflow: TextOverflow.ellipsis,
            //     style: TextStyle(color: Colors.blue, fontSize: 14),
            //   ),
            // ),
            //Answer button with last message
            GestureDetector(
                onTap: () {
                  MyUsersApp_Provider userProviderTst =
                      Provider.of<MyUsersApp_Provider>(context, listen: false);
                  if (userProviderTst.userApp.id.toString().isEmpty) {
                    navigateGeustUserToLoginOrCreateAccount(context);
                  } else {
                    ToWhereListOrRoomFromIneerOurOuter(
                        coreMainModel.id.toString());
                  }
                },
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      convMessageModel.id.toString().isNotEmpty
                          ? Expanded(
                              child: Container(
                                // width: MediaQuery.of(context).size.width*.55,
                                height: 45,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                      12.5), // Half of the height for a circular shape
                                  border: Border.all(
                                    color: Colors
                                        .grey, // Or any color you prefer for the border
                                    width:
                                        0.5, // Adjust the border width as needed
                                  ),
                                ),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  child: Directionality(
                                    textDirection: TextDirection.rtl,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 2.0),
                                          child: Text(
                                            //${coreMainModel.Number_Conversations.toString()}
                                            // ((${convMessageModel.msg_Content}))
                                            '${(IsStore == convMessageModel.SenderID.toString() || idUSer == convMessageModel.SenderID.toString()) ? "انا : " : "هو : "}',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 2.0),
                                          child: Text(
                                            //${coreMainModel.Number_Conversations.toString()}
                                            // ((${convMessageModel.msg_Content}))
                                            '${convMessageModel.msg_Content}',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                      convMessageModel.id.toString().isNotEmpty
                          ? Container(
                              width: 1,
                              height: 40,
                              color: Colors.black,
                            )
                          : SizedBox.shrink(),
                      Container(
                        width: 120,
                        height: 45,
                        decoration: BoxDecoration(
                          color: ColorsConstant.appGreen,
                          borderRadius: BorderRadius.circular(
                              12.5), // Half of the height for a circular shape
                          border: Border.all(
                            color: Colors
                                .white, // Or any color you prefer for the border
                            width: 2.0, // Adjust the border width as needed
                          ),
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  //${coreMainModel.Number_Conversations.toString()}
                                  // ((${convMessageModel.msg_Content}))
                                  '${(IsStore == coreMainModel.StoreId.toString() || idUSer == coreMainModel.UserId.toString()) ? "الردود" : "اجب"}',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 14),
                                ),
                              ),
                              SvgPicture.asset(ImageLinksConstant.messageIcon)
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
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
          checkOwner.checkOwnerByIDForCore(userAppMain, coreMainModel)
              ? Expanded(
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildPopupMenu(context),
                  ],
                ))
              : SizedBox.shrink(), //ShowAction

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
                      // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                      '${firebaseUploadPublicUrl(URlAvataOwner.toString())}',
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
      color: Colors.white,
      onSelected: (String value) {
        if (value == 'details') {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => DetailsAskItemPage(
              key: key,
              IsStore: IsStore,
              role: role,
              idUSer: idUSer,
              coreMainModel: coreMainModel,
              index: index,
              userAppMain: userAppMain,
              token: token,
              imagePath: imagePath,
              gSpecialLocalDataProvider: gSpecialLocalDataProvider,
              titleValueProperty: titleValueProperty,
              titleDepartment: titleDepartment,
              titleCategory: titleCategory,
            ),
          ));
        } else if (value == 'Edit') {
          // AddADSFunServicesG(context, 2, coreMainModel, false);
          AddASKFunServicesG(
              context,
              2,
              coreMainModel,
              false,
              coreMainModel.DepartmentId.toString(),
              coreMainModel.Governorate.toString(),
              coreMainModel.Phone_Contact.toString(),
              'AskStage');
        } else if (value == 'Delete') {
          _showDeleteDialog(context);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('details', Icons.remove, 'التفاصيل'),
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
            color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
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
            fontSize: 14,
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
            fontSize: 14,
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
                  fontSize: 14,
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
              MyUsersApp_Provider userProviderTst =
                  Provider.of<MyUsersApp_Provider>(context, listen: false);
              if (userProviderTst.userApp.id.toString().isEmpty) {
                navigateGeustUserToLoginOrCreateAccount(context);
              } else {
                ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
              }
            }
          }),
          // _buildCloudContainer(context),
        ],
      ),
    );
  }

  Widget _buildStatContainer(BuildContext context, String text, String asset,
      Color color, Function onTap) {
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
                          fontSize: 14,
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

  Widget _buildMEdiaOfAskSection(BuildContext context) {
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
        // checkOwner.checkOwnerByIDForCore(myUsersApp_Provider.userApp,coreMainModel)?
        // Positioned(
        //   top: 10,
        //   left: 10,
        //   child:  _buildStatsShow(context)
        //   ,)
        //     :
        // Positioned(
        //     bottom: 10,
        //     left: 10,
        //     child:_buildContactAction(context))

        //_buildContactAction
      ],
    );
  }
}
