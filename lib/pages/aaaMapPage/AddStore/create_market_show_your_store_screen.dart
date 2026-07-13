import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/AskJuhaItemAI/ExpandableText.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class CreateMarketShowYourStoreScreen extends StatefulWidget {
  const CreateMarketShowYourStoreScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketShowYourStoreScreen> createState() =>
      _CreateMarketShowYourStoreScreenState();
}

class _CreateMarketShowYourStoreScreenState
    extends State<CreateMarketShowYourStoreScreen> {
  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel =
      StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider;
  File? _photo;
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode = 0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider =
        Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider =
        Provider.of<GSpecialLocalDataProvider>(context, listen: false);

    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());

    _photo = generalProvider.storesModel.photoF;

    AddEditMode = generalProvider.viewStoresModelAddEdit;
    print(storeModel.TitleStore);
    print('${firebaseUploadPublicUrl(storeModel.StroeLogoImg!.filename.toString())}');
//
  }

  String buildCategories() {
    String str = '';

    int il=0;
    storeModel.ListCategories!.forEach((element) {
      //SettingCategoriesModel.fromMap(element).CategoriesAr.toString()+' ,'

      str += SettingCategoriesModel.fromMap(element.toJsonID()).CategoriesAr.toString();
      str += il== storeModel.ListCategories!.length-1?" ":" , ";

      il++;
    });

    return str;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 32,
        ),
        Container(
          // height: 500,
          margin: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                    blurRadius: 24,
                    offset: const Offset(1, 6),
                    color: Colors.black.withOpacity(0.1)),
              ]),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                // margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: ColorsConstant.whiteWithGray),
                child:
                AddEditMode==1?
                _photo != null
                    ? Image.file(_photo!)
                    :
                Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(ImageLinksConstant.addImageIcon),
                          Text(
                            "العناصر المضافة سوف تظهر هنا",
                            style: TextStyle(color: ColorsConstant.graniteGray),
                          )
                        ],
                      )
                :
                Image.network(
                  //userApp.urlImageAvatar!['filename'].toString()
                  // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
                  '${firebaseUploadPublicUrl(storeModel.StroeLogoImg!.filename.toString())}',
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
                  height: 114,
                  width: 114,
                  // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                  headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                    'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                  },



                )
                ,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                alignment: Alignment.centerRight,
                child: Text(
                  storeModel.TitleStore.toString(),
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
              ),
              Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerRight,
                  child: Text(
                    buildCategories(),
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.normal,
                        fontSize: 16),
                  )),
              const SizedBox(
                height: 10,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                alignment: Alignment.centerRight,
                child: ExpandableText(
                  text: storeModel.DescriptionStore.toString(),
                  textDirection: TextDirection.rtl,
                  color:  ColorsConstant.graniteGray,
                  // softWrap: true,
                  // style: TextStyle(
                  //     color: ColorsConstant.graniteGray,
                  //     fontWeight: FontWeight.normal,
                  //     fontSize: 16),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SocialContent(
                  text: storeModel.StoreMob1WhatsApp.toString(),
                  icon: Icon(
                    CupertinoIcons.phone_circle_fill,
                    color: Colors.black,
                  )),
              SocialContent(
                text: storeModel.StoreFacebookURL.toString(),
                icon: Icon(
                  Icons.facebook,
                  color: Colors.black,
                ),
              ),
              SocialContent(
                  text: storeModel.StoreGovernorate.toString(),
                  icon: Icon(
                    Icons.location_on_sharp,
                    color: Colors.black,
                  )),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
        // Container(
        //   margin: const EdgeInsets.only(top: 30, bottom: 26),
        //   alignment: Alignment.center,
        //   child: const Text(
        //     "تهانينا... تم انشاء متجرك الخاص",
        //     textDirection: TextDirection.rtl,
        //     style: TextStyle(
        //         color: Colors.pink,
        //         fontWeight: FontWeight.normal,
        //         fontSize: 20),
        //   ),
        // ),

      ],
    );
  }
}

class MyCustomStep extends StatelessWidget {
  final int index;

  const MyCustomStep({Key? key, this.index = 1}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(children: [
            ContainerStep(isActive: index > 0),
            ContainerStep(isActive: index > 1),
            ContainerStep(isActive: index > 2),
            ContainerStep(isActive: index > 3),
          ]),
        ));
  }
}

class ContainerStep extends StatelessWidget {
  final bool isActive;

  const ContainerStep({Key? key, this.isActive = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
      margin: const EdgeInsets.all(1),
      height: 6,
      decoration: BoxDecoration(
        color: (isActive) ? Colors.blue : Colors.grey,
        borderRadius: BorderRadius.circular(10),
      ),
    ));
  }
}

class SocialContent extends StatelessWidget {
  final String? text;
  final Widget? icon;
  const SocialContent({Key? key, this.text, this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerRight,
            child: Text(
              text!.toString(),
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.normal,
                  fontSize: 16),
            ),
          ),
          icon!
        ],
      ),
    );
  }
}
