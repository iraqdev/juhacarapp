// import 'dart:async';
//
// import 'package:animated_text_kit/animated_text_kit.dart';
// import 'package:emojis/emojis.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:juhacar/FunServices/convertNumberToArabic.dart';
// import 'package:juhacar/constants.dart';
// import 'package:juhacar/constants/utils.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
// import 'package:juhacar/model/juhacarModels/StoresModel.dart';
// import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/categroy_search_widget.dart';
// import 'package:juhacar/theme.dart';
// import 'package:numeric_keyboard/numeric_keyboard.dart';
// import 'package:provider/provider.dart';
//
//
// class oldAddEdit_CoreDetails_FirstScreen extends StatefulWidget {
//   const oldAddEdit_CoreDetails_FirstScreen({Key? key}) : super(key: key);
//
//   @override
//   State<oldAddEdit_CoreDetails_FirstScreen> createState() => _oldAddEdit_CoreDetails_FirstScreenState();
// }
//
// class _oldAddEdit_CoreDetails_FirstScreenState extends State<oldAddEdit_CoreDetails_FirstScreen> {
//   late CoreMainModel coreMainModelFormData ;
//   final TextEditingController _DepartmentSelected=TextEditingController();
//   final TextEditingController _CategoriesSelected=TextEditingController();
//   final TextEditingController _CoreTitle=TextEditingController();
//   final TextEditingController _CoreDescrption=TextEditingController();
//   final TextEditingController _CoreShowPrice=TextEditingController();
//   final TextEditingController _CorePrice=TextEditingController();
//
//
//   List<SettingDepartmentModel> ListDepartment =[];
//   List<SettingCategoriesModel> ListCategories =[];
//
//
//
//   final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
//   late MyUsersApp_Provider myUsersApp_Provider;
//   late GeneralProvider_provider generalProvider;
//   late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
//   late GSpecialLocalDataProvider gSpecialLocalDataProvider;
//   late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
//
//
//   int AddEditMode = 0;
//   @override
//   void initState() {
//     super.initState();
//     myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//     generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
//     gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//     globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
//     ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
//
//     storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
//     AddEditMode = generalProvider.viewStoresModelAddEdit;
//
//     SettingDepartmentModel settingDepartmentModel = SettingDepartmentModel.fromMap(storeModel.ListDepartmentActive![0]);
//     ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
//     final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
//     this.coreMainModelFormData  = provider.coreMainModel;
//     _DepartmentSelected.text =storeModel.DepartmentActive.toString();
//     if (AddEditMode == 1) {
//
//
//       coreMainModelFormData.Status_Show = 'select';
//
//       coreMainModelFormData.ShowPrice = 'select';
//
//       coreMainModelFormData.currencyType = 'select';
//
//       coreMainModelFormData.PriceVal=0;
//
//     }
//
//     // UpdateISStop();
//     checkStatus();
//   }
//
//   /*
//   coreMainModelFormData
//
//
//
//
//
//    */
//   Future<void> checkStatus()async {
//     Future.delayed(Duration(milliseconds: 500),(){
//       if(
//       _DepartmentSelected.text.isNotEmpty &&_CategoriesSelected.text.isNotEmpty &&_CoreTitle.text.isNotEmpty
//           &&
//           _CoreDescrption.text.isNotEmpty &&_CoreShowPrice.text.isNotEmpty
//
//       ){
//         globalKeyStatusForm_Provider.setKeyFormStateGK(true);
//       }else{
//         globalKeyStatusForm_Provider.setKeyFormStateGK(false);
//       }
//     });
//
//   }
//
//
//   @override
//   void dispose() {
//     // _CoreTitle.dispose();
//     // _CoreDescrption.dispose();
//     // _DepartmentSelected.dispose();
//     // _CategoriesSelected.dispose();
//     // Remove the listener before disposing of the controller
//     _CorePrice.removeListener((){});
//     // Dispose of the controller to free up resources
//     _CorePrice.dispose();
//     print('dispose');
//     super.dispose();
// //
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return   SingleChildScrollView(
//       child: Column(
//         children:   [
//
//
//           const MyTitleCustomTextFiled(
//             title: "النوع",
//             value: "S 550vv",
//           ),
//
//           const MyTitleCustomTextFiled(
//             title: "سنة الصنع",
//             value: "2002",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "المواصفات الإقليمية",
//             value: "مواصفات خليجية",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "الحالة",
//             value: "مستخدم",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "عداد الكيلومتر",
//             value: "16.000 Km",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "طلاء السيارة",
//             value: "مطلية",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "حالة الهيكل",
//             value: "جيد",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "نوع الوقود",
//             value: "بنزين",
//           ),
//           MyListCustomTextFiled(
//             title: "المواصفات الداخلية",
//             value:   const ["ABS","رادار","فتحة"],
//           ),
//           const MyTitleCustomTextFiled(
//             title: "الحالة الجمركية",
//             value: "مجمركة",
//           ),
//           const MyTitleCustomTextFiled(
//             title: "اللون",
//             value: "ازرق",
//           ),
//
//
//
//           const SizedBox(
//             height: 150,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class BigTextFiledQuestionContainer extends StatelessWidget {
//   const BigTextFiledQuestionContainer({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           decoration: BoxDecoration(
//               border:
//               Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
//               borderRadius: BorderRadius.circular(10)),
//           child: Column(
//             children: [
//               Container(
//                 alignment: Alignment.bottomRight,
//                 margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
//                 child: const Text("الوصف",
//                     textDirection: TextDirection.rtl,
//                     style: TextStyle(
//                         fontSize: 16,
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold)),
//               ),
//               Directionality(
//                 textDirection: TextDirection.rtl,
//                 child: TextFormField(
//                   maxLines: 4,
//                   decoration: InputDecoration(
//                     focusColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderSide: BorderSide.none,
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//
//                     focusedBorder: const OutlineInputBorder(
//                       borderSide: BorderSide.none,
//                     ),
//
//                     hintText: "",
//
//                     //make hint text
//                     hintStyle: const TextStyle(
//                       color: Colors.grey,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//         Container(
//           alignment: Alignment.topRight,
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           child: Text("قم بإضافة وصف مناسب للعنصر الذي تود بيعه",
//               textDirection: TextDirection.rtl,
//               style:
//               TextStyle(fontSize: 12, color: ColorsConstant.graniteGray)),
//         ),
//       ],
//     );
//   }
// }
//
// class MyTitleCustomTextFiled extends StatelessWidget {
//   final String? value;
//   final String? title;
//
//   const MyTitleCustomTextFiled({Key? key, this.title, this.value})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(
//           height: 10,
//         ),
//         (false)
//             ? Row(
//           children: [
//             Container(
//               margin: const EdgeInsets.only(left: 10),
//               child: Text(" يرجى ملى هذا الحقل",
//                   textDirection: TextDirection.rtl,
//                   style: TextStyle(
//                       fontSize: 14, color: ColorsConstant.appRed)),
//             ),
//             SvgPicture.asset(ImageLinksConstant.wrongIcon),
//           ],
//         )
//             : const SizedBox(),
//         Container(
//           alignment: Alignment.center,
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: BoxDecoration(
//               border:
//               Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
//               borderRadius: BorderRadius.circular(10)),
//           child: (true)
//               ? Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 10),
//                 alignment: Alignment.centerRight,
//                 width: double.infinity,
//                 child:   Text(
//                   title!,
//                   style: const TextStyle(color: Colors.black, fontSize: 14),
//                 ),
//               ),
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 10),
//                 alignment: Alignment.centerRight,
//                 width: double.infinity,
//                 child: Text(value.toString(),
//                     style: const TextStyle(
//                         color: Colors.blue,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16)),
//               )
//             ],
//           )
//               : Container(
//             margin:
//             const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
//             alignment: Alignment.centerRight,
//             width: double.infinity,
//             child: const Text(
//               "العنوان",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
//
// class MyListCustomTextFiled extends StatefulWidget {
//   List<String>? value;
//   String? title;
//
//   MyListCustomTextFiled({Key? key, this.title, this.value})
//       : super(key: key);
//
//   @override
//   State<MyListCustomTextFiled> createState() => _MyListCustomTextFiledState();
// }
// class _MyListCustomTextFiledState extends State<MyListCustomTextFiled> {
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SizedBox(
//           height: 10,
//         ),
//         (false)
//             ? Row(
//           children: [
//             Container(
//               margin: const EdgeInsets.only(left: 10),
//               child: Text(" يرجى ملى هذا الحقل",
//                   textDirection: TextDirection.rtl,
//                   style: TextStyle(
//                       fontSize: 14, color: ColorsConstant.appRed)),
//             ),
//             SvgPicture.asset(ImageLinksConstant.wrongIcon),
//           ],
//         )
//             : const SizedBox(),
//         Container(
//           alignment: Alignment.center,
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: BoxDecoration(
//               border:
//               Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
//               borderRadius: BorderRadius.circular(10)),
//           child: (   widget.value!.isNotEmpty)
//               ? Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//
//             children: [
//               Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 10),
//                 alignment: Alignment.centerRight,
//                 width: double.infinity,
//                 child:   Text(
//                   widget.title!,
//                   style: const TextStyle(color: Colors.black, fontSize: 14),
//                 ),
//               ),
//               Container(height: 30,
//                 margin: const EdgeInsets.all(10),
//                 child: ListView.builder(reverse: true,scrollDirection: Axis.horizontal,shrinkWrap: false,itemCount:  widget.value!.length,itemBuilder: (context, index) {
//                   return        Container(
//
//                     margin: const EdgeInsets.symmetric(horizontal: 4),
//                     padding: const EdgeInsets.symmetric(horizontal: 5),
//                     alignment: Alignment.centerRight,
//                     decoration:   BoxDecoration(
//                         borderRadius: BorderRadius.circular(4),
//                         color: Colors.blue
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//
//                         GestureDetector(
//                           onTap: (){
//
//                             setState(() {
//                               widget.value!.removeAt(index);
//                             });
//
//                           },
//                           child: const Icon(Icons.clear,color: Colors.white,),
//                         ),
//                         const SizedBox(width: 20,),
//                         Text( widget.value![index].toString(),
//                             style: const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 16)),
//                       ],
//                     ),
//                   );
//                 },),)
//             ],
//           )
//               : Container(
//             margin:
//             const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
//             alignment: Alignment.centerRight,
//             width: double.infinity,
//             child:   Text(
//               widget.title.toString(),
//               style: const TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
