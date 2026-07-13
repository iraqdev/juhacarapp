import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/ArabicDateView.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/MediaCarousel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

class DetailsAnyItemPage extends StatelessWidget {
  // final VoidCallback onRemove;
  final CoreMainModel coreMainModel;
  final int index;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final String titleValueProperty;
  final String titleDepartment;
  final String titleCategory;
  final String token;
  var key;

  DetailsAnyItemPage({
    required this.coreMainModel,
    required this.index,
    required this.gSpecialLocalDataProvider,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    required this.token,
    // required this.onRemove,
    this.key,
  }) : super(key: key); //

  @override
  Widget build(BuildContext context) {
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
    return SingleChildScrollView(
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                // height: coreMainModel.ListMedia!.length > 0 ? 550 : 300,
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
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(coreMainModel.CoreOrAsk.toString()),
                        ),
                        Expanded(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  NameOwner,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12),
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  //Fintil.DateFormat.yMMMMEEEEd().format(coreMainModel.DateCreated!)
                                  formatDate(coreMainModel.DateCreated!
                                          .toLocal()) +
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
                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Text(
                          //       "كرار الحسناوي",
                          //       style: TextStyle(fontWeight: FontWeight.bold),
                          //     ),
                          //     Text(
                          //       "منذ 3 أيام",
                          //       style: TextStyle(color: Colors.grey, fontSize: 12),
                          //     ),
                          //   ],
                          // ),
                        ),
                        SizedBox(width: 10),
                        Padding(
                          padding: const EdgeInsets.only(top: 5.0, right: 5),
                          child: CircleAvatar(
                            backgroundColor: Colors.grey,
                            radius: 22,
                            backgroundImage: URlAvataOwner.isNotEmpty
                                ? Image.network(
                                    //userApp.urlImageAvatar!['filename'].toString()
                                    // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                                    '${firebaseUploadPublicUrl(URlAvataOwner.toString())}',
                                    loadingBuilder: (BuildContext context,
                                        Widget child,
                                        ImageChunkEvent? loadingProgress) {
                                      if (loadingProgress == null) {
                                        return child;
                                      }
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value: loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  loadingProgress
                                                      .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                    fit: BoxFit.fitHeight,
                                    errorBuilder:
                                        (context, exception, stackTrack) =>
                                            Icon(
                                      Icons.error,
                                      size: 32,
                                    ),
                                    height: 32,
                                    width: 32,
                                    // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                                    headers: {
                                      'Content-Type':
                                          'application/json; charset=UTF-8',
                                      'x-auth-token': token.toString(),
                                    },
                                  ).image
                                : Image.asset("assets/icons/gallery.png").image,
                            child: URlAvataOwner.isEmpty
                                ? Icon(Icons.error,
                                    size:
                                        32) // Display an icon when image URL is empty
                                : null,
                          ),
                        ),
                      ],
                    ),
                    coreMainModel.ListMedia!.length > 0
                        ? Directionality(
                            textDirection: TextDirection.rtl,
                            child: ImageCarousel(
                                coreMainModelFormData: coreMainModel),
                          )
                        : SizedBox.shrink(),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 16.0, left: 16),
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: ExpandableText(
                          text: coreMainModel.Title.toString(),
                          isExpanded: true,
                          fontSize: 14,
                          //"احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي"
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(10),
                      child: const Text(
                        "التصنيف",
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
                onPressed: () {},
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }
}
