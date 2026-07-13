import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/GStoreListManagement.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

import 'EditInfoMid/EditimageProfileScreen.dart';

class EditProfileScreen extends StatefulWidget {
  final bool itsMostEditInfo; // Added optional parameter
  final String NameUser; //NameUser//urlImageAvatar
  final String FileName;
  const EditProfileScreen(
      {Key? key,
      this.itsMostEditInfo = false, // Use const here
      this.NameUser = '',
      this.FileName = ''})
      : super(key: key);

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // bool itsMostEditInfo = false; // Track if user needs to edit info

  TextEditingController nameControl = TextEditingController();
  FocusNode governorateFocusNode = FocusNode();
  final GlobalKey _dropdownKey = GlobalKey();

  void _openDropdown() {
    // Simulate the dropdown opening by triggering the GestureDetector's onTap
    GestureDetector? gestureDetector;
    _dropdownKey.currentContext?.visitChildElements((element) {
      if (element.widget is GestureDetector) {
        gestureDetector = element.widget as GestureDetector?;
      }
    });

    // Simulate the tap event to open the dropdown
    gestureDetector?.onTap?.call();
  }

  @override
  void initState() {
    super.initState();

    MyUsersApp_Provider myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);

    nameControl.text = myUsersApp_Provider.userApp.NameUser.toString();

    // Listen for focus events on the governorate dropdown
    governorateFocusNode.addListener(() {
      if (governorateFocusNode.hasFocus) {
        // Open the dropdown programmatically
        _openDropdown();
      }
    });
  }

  @override
  void dispose() {
    governorateFocusNode.dispose();
    nameControl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: const Text(
            "البيانات الشخصية",
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28),
          ),
          leading: IconButton(
              onPressed: () {
                if (widget.itsMostEditInfo == true) {
                  MyUsersApp_Provider myUsersApp_ProviderForTest =
                      Provider.of<MyUsersApp_Provider>(context, listen: false);
                  Map<String, dynamic>? urlImageAvatar =
                      myUsersApp_ProviderForTest.userApp.urlImageAvatar;
                  if ((myUsersApp_ProviderForTest.userApp.NameUser
                              .toString()
                              .isEmpty ||
                          myUsersApp_ProviderForTest.userApp.NameUser
                                  .toString()
                                  .length <
                              2) ||
                      (urlImageAvatar == null ||
                          urlImageAvatar['filename'].toString().isEmpty)) {
                    showSnackBar(
                        context, 'يجب تحديث معلوماتك اسمك وصورة الشخصية');
                  } else {
                    Navigator.of(context).pop();
                  }
                } else {
                  Navigator.of(context).pop();
                }
              },
              icon: Icon(Icons.arrow_back_rounded)),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 24),
                EditimageProfileScreen(),
                SizedBox(height: 4),
                Text('اضغط على الصورة لتغيير الصورة'),
                SizedBox(height: 32),
                Consumer<MyUsersApp_Provider>(
                  builder: (context, cart, child) {
                    return Column(
                      children: [
                        TextField(
                          controller: nameControl,
                          decoration: InputDecoration(
                            labelText: 'الاسم الكامل',
                            hintText: 'مثال: محمد احمد',
                            border: UnderlineInputBorder(),
                          ),
                          onEditingComplete: () {
                            print(nameControl.text);
                            cart.userApp.NameUser = nameControl.text;
                            updateValue(context, cart.userApp);
                            FocusScope.of(context)
                                .requestFocus(governorateFocusNode);
                          },
                        ),
                        SizedBox(height: 24),
                        DropdownButtonFormField<String>(
                          key: _dropdownKey,
                          focusNode: governorateFocusNode,
                          decoration: InputDecoration(
                            labelText: 'المحافظة',
                          ),
                          items: [
                            DropdownMenuItem(
                                child: Text(
                                  'اختيار محافظة',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.w100),
                                ),
                                value: 'اختيار محافظة',
                                enabled: false,
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'بغداد',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'بغداد',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'البصرة',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'البصرة',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'نينوى',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'نينوى',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'أربيل',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'أربيل',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'السليمانية',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'السليمانية',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'دهوك',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'دهوك',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'كركوك',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'كركوك',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'صلاح الدين',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'صلاح الدين',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'ديالى',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'ديالى',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'الأنبار',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'الأنبار',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'بابل',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'بابل',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'كربلاء',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'كربلاء',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'النجف',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'النجف',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'القادسية',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'القادسية',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'المثنى',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'المثنى',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'ذي قار',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'ذي قار',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'ميسان',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'ميسان',
                                alignment: Alignment.centerRight),
                            DropdownMenuItem(
                                child: Text(
                                  'واسط',
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                value: 'واسط',
                                alignment: Alignment.centerRight),
                          ],
                          initialValue: const <String>{
                            'بغداد',
                            'البصرة',
                            'نينوى',
                            'أربيل',
                            'السليمانية',
                            'دهوك',
                            'كركوك',
                            'صلاح الدين',
                            'ديالى',
                            'الأنبار',
                            'كربلاء',
                            'بابل',
                            'النجف',
                            'القادسية',
                            'المثنى',
                            'ذي قار',
                            'ميسان',
                            'واسط',
                          }.contains(cart.userApp.RegionCode)
                              ? cart.userApp.RegionCode
                              : null,
                          onChanged: (value) {
                            // setState(() {
                            cart.userApp.RegionCode = value;
                            // });
                            updateValue(context, cart.userApp);
                          },
                        ),
                        SizedBox(
                          height: 150,
                        ),
                        // Text('هذه المعلومات ضرورية ليمكن التواصل معك بشكل'),
                        /*

              if(widget.itsMostEditInfo==true){
                MyUsersApp_Provider  myUsersApp_ProviderForTest = Provider.of<MyUsersApp_Provider>(context, listen: false);
                Map<String, dynamic>? urlImageAvatar = myUsersApp_ProviderForTest.userApp.urlImageAvatar;
                if((myUsersApp_ProviderForTest.userApp.NameUser.toString().isEmpty ||myUsersApp_ProviderForTest.userApp.NameUser.toString().length<2) || (urlImageAvatar == null || urlImageAvatar['filename'].toString().isEmpty)){
                         */
                        (widget.itsMostEditInfo == true) &&
                                ((cart.userApp.NameUser.toString().isEmpty ||
                                        cart.userApp.NameUser
                                                .toString()
                                                .length <
                                            2) ||
                                    (cart.userApp.urlImageAvatar == null ||
                                        cart.userApp.urlImageAvatar!['filename']
                                            .toString()
                                            .isEmpty))
                            ? Text(
                                'يجب تحديث بيانات اسمك وتثبيت صورة شخصية',
                                style: TextStyle(color: Colors.red),
                              )
                            : (widget.itsMostEditInfo == true)
                                ? Container(
                                    child: Column(
                                    children: [
                                      Text(
                                          'معلوماتك الشخصية مكتملة يمكنك الانتقال الى الصفحة الرئيسية'),
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        child: const Text(
                                          'الانتقال الى الصفحة الرئيسية',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ColorsConstant.appBlue,
                                        ),
                                      ),
                                    ],
                                  ))
                                : SizedBox.shrink()
                        // ElevatedButton(
                        //   onPressed: (){
                        //     if(widget.itsMostEditInfo==true){
                        //       MyUsersApp_Provider  myUsersApp_ProviderForTest = Provider.of<MyUsersApp_Provider>(context, listen: false);
                        //       Map<String, dynamic>? urlImageAvatar = myUsersApp_ProviderForTest.userApp.urlImageAvatar;
                        //       if((myUsersApp_ProviderForTest.userApp.NameUser.toString().isEmpty ||myUsersApp_ProviderForTest.userApp.NameUser.toString()==widget.NameUser.toString()) || (urlImageAvatar == null || urlImageAvatar['filename'].toString().isEmpty)){
                        //         showSnackBar(context, 'يجب تحديث معلوماتك اسمك وصورة الشخصية');
                        //       }else{
                        //         Navigator.of(context).pop();
                        //       }
                        //
                        //
                        //     }else{
                        //       Navigator.of(context).pop();
                        //     }
                        //
                        //
                        //
                        //   },
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween, // Align items with space between
                        //     children: [
                        //
                        //       const Icon(
                        //         Icons.arrow_back_rounded,
                        //         color: Colors.white,
                        //       ),
                        //       const Text(
                        //         'حفظ ورجوع',
                        //         style: TextStyle(color: Colors.white),
                        //       ),
                        //     ],
                        //   ),
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: ColorsConstant.appBlue,
                        //   ),
                        // ),
                      ],
                    );
                  },
                ),

                // Spacer(),
                // ElevatedButton(
                //   onPressed: () {
                //
                //
                //   },
                //   style: ElevatedButton.styleFrom(
                //     minimumSize: Size(double.infinity, 48),
                //     backgroundColor: Colors.blue,
                //   ),
                //   child: Text(
                //     itsMostEditInfo ? 'الرجاء إكمال المعلومات الشخصية' : 'تم إكمال التسجيل',
                //     style: const TextStyle(
                //       fontSize: 18,
                //       color: Colors.white,
                //     ),
                //   ),
                // ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textAndTitle({title, subTitle, onPress}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Text(
                    subTitle,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                ],
              ),
            ),
            IconButton(onPressed: onPress, icon: Icon(Icons.edit))
          ],
        ),
        const Divider(
          thickness: 2,
          color: Color(0xFF333533),
        ),
      ],
    );
  }

  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
  Future<void> updateValue(
      BuildContext context, UserApp UserAppFormData) async {
    MyUsersApp_Provider myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    GStoreListManagement_provider _gStoreListManagement =
        Provider.of<GStoreListManagement_provider>(context, listen: false);
    myUsersApp_Provider.setViewMainAddEdit(2, UserAppFormData);
    bool retDataEdit = await mDbBasicInfoFun.updateDocFun(
        UserApp.staticNameCollection(),
        UserAppFormData.id.toString(),
        UserAppFormData.toJsonWithOutImage(),
        myUsersApp_Provider.userApp.token.toString(),
        context);

    if (retDataEdit == true) {
      myUsersApp_Provider.setViewMainAddEdit(0, UserAppFormData);
      if (_gStoreListManagement.userOfJuhaProfile.id.toString() ==
          UserAppFormData.id.toString()) {
        _gStoreListManagement.changeInfoUserForJuhaProfile(UserAppFormData);
      }
    }
  }
}
