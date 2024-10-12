import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as Fintil;
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/DetailsAskItemPageDir/DetailsAskItemPage.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/pages/aaaMapPage/message/ItemWithListConversations/ItemWithListConversationsPage.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class DetailsAskItemPage extends StatelessWidget {
  final String role;
  final String idUSer;
  final String IsStore;
  final CoreMainModel coreMainModel;
  final int index;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final String imagePath;
  final String token;
  final String titleValueProperty;
  final String titleDepartment;
  final String titleCategory;

  var key;

  DetailsAskItemPage({
    required this.role,
    required this.idUSer,
    required this.coreMainModel,
    required this.index,
    required this.gSpecialLocalDataProvider,
    required this.imagePath,
    required this.token,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    required this.IsStore,
    this.key, // Adding the key parameter
  }) : super(key: key); //

  @override
  Widget build(BuildContext context) {
    String URlAvataOwner = '';
    String NameOwner = '';
    String OwnerIdUser = coreMainModel.UserId.toString().trim();
    String OwnerIdStore = coreMainModel.StoreId.toString().trim();
    String goToStoreOrUser='';
    if(coreMainModel.UserId.toString().trim()==coreMainModel.StoreId.toString().trim()){
      URlAvataOwner = coreMainModel.UserImg!.filename.toString();
      NameOwner     = coreMainModel.UserName.toString();
      goToStoreOrUser='user';

    }else{
      URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
      NameOwner     = coreMainModel.StoreName.toString();
      goToStoreOrUser='store';

    }
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('تفاصيل الطلب'),
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward_rounded,size: 32,),
            onPressed: () {
              Navigator.of(context).pop(); // زر العودة
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                height: coreMainModel.ListMedia!.length > 0 ? 550 : 300,
                // margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 16),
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
                              ((idUSer == coreMainModel.UserId.toString()) == true) ||
                                  ((role.toString() == 'developer' || role.toString() == 'FullAdmin'))
                                  ? _buildPopupMenu(context)
                                  : SizedBox.shrink(),
                              const SizedBox(
                                width: 2,
                              ),
                              SizedBox(
                                child: Text(
                                  Fintil.DateFormat.yMMMMEEEEd().format(coreMainModel.DateCreated!),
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
                              Text(NameOwner.toString(), overflow: TextOverflow.fade, maxLines: 1),
                              SizedBox(width: 10),
                              CircleAvatar(
                                backgroundColor: Colors.grey,
                                radius: 20,
                                backgroundImage:
                                URlAvataOwner.isNotEmpty
                                    ?
                                Image.network(
                                  //userApp.urlImageAvatar!['filename'].toString()
                                  // '$imageload${"thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString()}',
                                  '$imageload${URlAvataOwner.toString()}',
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
                                child: URlAvataOwner.isEmpty
                                    ? Icon(Icons.error, size: 32) // Display an icon when image URL is empty
                                    : null,
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    coreMainModel.ListMedia!.length > 0 ? _buildMEdiaOfAskSection(context) : SizedBox.shrink(),
                    Container(
                      margin: const EdgeInsets.all(10),
                      child: Text(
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
                      child: Text(
                        "${titleDepartment}",
                        style: TextStyle(color: Colors.blue, fontSize: 16),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(10),
                      child: Text(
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (String value) {
        if (value == 'Edit') {
          // قم بتنفيذ وظيفة التحرير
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

  PopupMenuItem<String> _buildPopupMenuItem(String value, IconData icon, String text) {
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
            title: Text('حذف العنصر'),
            content: Text('هل أنت متأكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('إلغاء'),
              ),
              TextButton(
                onPressed: (){},
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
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
            child: imagePath != null && imagePath.isNotEmpty
                ? Image.network(
              '$imageload${imagePath.toString()}',
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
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
            )
                : Image.asset(
              'assets/icons/placeholder_image.png', // Path to a placeholder image asset
              fit: BoxFit.cover,
              height: (MediaQuery.of(context).size.height * 0.55) / 2.2,
              width: double.infinity,
            ),
          ),
        ),
      ],
    );
  }

}
