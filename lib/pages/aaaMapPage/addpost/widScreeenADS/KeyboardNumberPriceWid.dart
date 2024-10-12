// // import 'dart:async';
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
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:juhacar/ramiwork/screen/search/widget/categroy_search_widget.dart';
// import 'package:juhacar/theme.dart';
// import 'package:numeric_keyboard/numeric_keyboard.dart';
// import 'package:provider/provider.dart';
//
// class KeyboardNumberPriceWid extends StatefulWidget {
//   const KeyboardNumberPriceWid({Key? key}) : super(key: key);
//
//   @override
//   State<KeyboardNumberPriceWid> createState() => _KeyboardNumberPriceWidState();
// }
//
// class _KeyboardNumberPriceWidState extends State<KeyboardNumberPriceWid> {
//   late CoreMainModel coreMainModelFormData ;
//   final TextEditingController _DepartmentSelected=TextEditingController();
//   final TextEditingController _CategoriesSelected=TextEditingController();
//   final TextEditingController _CoreTitle=TextEditingController();
//   final TextEditingController _CoreDescrption=TextEditingController();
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
//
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
//   }
//
//
//
//
//   @override
//   void dispose() {
//     _CoreTitle.dispose();
//     _CoreDescrption.dispose();
//     _DepartmentSelected.dispose();
//     _CategoriesSelected.dispose();
//     print('dispose');
//     super.dispose();
// //
//   }
//   List<Widget> get BuildDepartmentWid {
//
//
//
//     List<Widget> LWb = [];
//     ListDepartment.forEach((element) {
//       print(element.AssetsImg.toString());
//       Widget Wb = GestureDetector(
//         onTap: () {
//           setState(() {
//             _DepartmentSelected.text = element.DepartmentAr.toString();
//             storeModel.DepartmentActive = _DepartmentSelected.text;
//             storeModel.ListDepartmentActive=[];
//             storeModel.ListDepartmentActive!.clear();
//             storeModel.ListDepartmentActive!.add(element.toJsonID());
//             ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==element.Department.toString().trim()).toList();
//
//             storeModel.ListCategories=[];
//             _CategoriesSelected.text='';
//             Navigator.pop(context);
//           });
//         },
//         child: MyDepartmentContainer(
//             text: element.DepartmentAr.toString(),
//             itsSelect: element.DepartmentAr.toString()==_DepartmentSelected.text.toString(),
//             icon:'./assets/'+element.AssetsImg.toString()),
//       );
//       LWb.add(Wb);
//     });
//     return LWb;
//   }
//
//   List<Widget> get BuildCategoriesWid {
//
//
//
//     List<Widget> LWb = [];
//     ListCategories.forEach((element) {
//       // print(element.AssetsImg.toString());
//       Widget Wb = GestureDetector(
//         onTap: () {
//           setState(() {
//             _CategoriesSelected.text = element.CategoriesAr.toString();
//             coreMainModelFormData.CategoryId = element.Categories;
//
//
//
//
//
//             Navigator.pop(context);
//           });
//         },
//         child: MyCategoryContainer(
//             text: element.CategoriesAr.toString(),
//             itsSelect: element.CategoriesAr.toString()==_CategoriesSelected.text.toString(),
//             icon:element.CategoriesLogoMain!['filename'].toString(),
//
//             token: myUsersApp_Provider.userApp.token.toString()),
//       );
//       LWb.add(Wb);
//     });
//     return LWb;
//   }
//   Widget otpNumberWidget(int position) {
//     try {
//       return Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(
//             border: Border.all(color: Colors.black, width: 0),
//             borderRadius: const BorderRadius.all(Radius.circular(8)),
//             color: Colors.white//foucseIndex==position?Colors.grey:
//         ),
//         child: Center(
//             child: Text(
//               PriceValFromCore[position],
//               style: TextStyle(color: Colors.black,fontFamily: 'DS-DIGIB',fontSize: 20,fontWeight: FontWeight.bold),
//             )),
//       );
//     } catch (e) {
//       return Container(
//         height: 40,
//         width: 40,
//         decoration: BoxDecoration(
//             border: Border.all(color: Colors.black, width: 0),
//             borderRadius: const BorderRadius.all(Radius.circular(8))),
//       );
//     }
//   }
//
//   String FullZeroPriceValFromCore='00000000';
//   String PriceValFromCore='00000000';
//   // bool isType=true;
//   // void UpdateISStop() {
//   //   setState(() {
//   //     isType=true;
//   //   });
//   //   restartableTimer = Timer(
//   //     Duration(seconds: 12),
//   //         () {
//   //       print('hay');
//   //
//   //       setState(() {
//   //         isType=false;
//   //       });
//   //     },
//   //   );
//   //
//   // }
//   // late Timer restartableTimer;
//   void _onKeyboardTap(String value) {
//
//     PriceValFromCore = coreMainModelFormData.PriceVal!.toInt().toString();
//     PriceValFromCore +=value;
//     coreMainModelFormData.PriceVal =double.parse( int.parse(PriceValFromCore).toString());
//     _CorePrice.text = coreMainModelFormData.PriceVal.toString();
//     if(PriceValFromCore.length<9){
//       int lenSZ = PriceValFromCore.length;
//       int c = 9-lenSZ;
//       PriceValFromCore  = FunFun.repeateInsertCharAt("", c, "0")+PriceValFromCore;
//       print(PriceValFromCore);
//     } else{
//       PriceValFromCore=PriceValFromCore;
//     }
//     setState(() {
//
//
//     });
//     // restartableTimer.cancel();
//     // UpdateISStop();
//
//
//   }
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return   Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: ColorsConstant.background,
//         elevation: 0.5,
//         actions: [
//           const Text(
//             "إضافة اعلان",
//             style: TextStyle(
//                 color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
//           ),
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(
//               Icons.arrow_forward,
//               size: 30,
//             ),
//             color: Colors.black,
//           ),
//         ],
//       ),
//       floatingActionButton: GestureDetector(
//         onTap: () {},
//         child: Container(
//           margin: const EdgeInsets.only(left: 10, right: 10),
//           height: 56,
//           alignment: Alignment.center,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             color: (false) ? ColorsConstant.blue : Colors.grey.withOpacity(0.4),
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: const Text(
//             "حفظ و نشر",
//             textDirection: TextDirection.rtl,
//             style: TextStyle(color: Colors.white, fontSize: 20),
//           ),
//         ),
//       ),
//       floatingActionButtonLocation:
//       FloatingActionButtonLocation.miniCenterDocked,
//       body: FractionallySizedBox(
//         heightFactor: 0.8,
//         child: Wrap(
//           alignment: WrapAlignment.center,
//           children: [
//             Container(
//               margin: const EdgeInsets.symmetric(vertical: 5),
//               width: 30,
//               height: 5,
//               decoration: BoxDecoration(
//                   color: Colors.grey,
//                   borderRadius: BorderRadius.circular(10)),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 SizedBox(
//                   width:
//                   MediaQuery.of(context).size.width * 0.10,
//                 ),
//                 const Text(
//                   "السعر",
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16),
//                 ),
//                 IconButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                     },
//                     icon:
//                     const Icon(Icons.arrow_forward_rounded))
//               ],
//             ),
//             const Divider(
//               thickness: 1,
//             ),
//             const SizedBox(
//               height: 32,
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children:<Widget>[Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child:
//                 Column(
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 16.0),
//                       child: Container(
//                           constraints:
//                           const BoxConstraints(maxWidth: 500),
//                           child: Directionality(
//                             textDirection: TextDirection.ltr,
//                             child: Row(
//                               mainAxisAlignment:MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//
//                               children: <Widget>[
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(0),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(1),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(2),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(3),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(4),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(5),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(6),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(horizontal: 2.0),
//                                   child: otpNumberWidget(7),
//                                 ),
//                                 // otpNumberWidget(4),
//                                 // otpNumberWidget(5),
//                               ],
//                             ),
//                           )),
//                     ),
//
//                     Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child:
//                         Center(child: Text(FunFun.convertNumberToArabic(PriceValFromCore), key: ValueKey<String>(FunFun.convertNumberToArabic(PriceValFromCore)),))
//         //                 Center(
//         //                   child:
//         //                   // isType==true?
//         //                   // AnimatedTextKit(
//         //                   //   animatedTexts: [
//         //                   //     TypewriterAnimatedText(
//         //                   //       FunFun.convertNumberToArabic(PriceValFromCore),
//         //                   //       textStyle: const TextStyle(
//         //                   //         fontSize: 14.0,
//         //                   //         fontWeight: FontWeight.bold,
//         //                   //       ),
//         //                   //       speed: const Duration(milliseconds: 100),
//         //                   //     ),
//         //                   //   ],
//         //                   //
//         //                   //
//         //                   //   repeatForever: true,
//         //                   //   pause: const Duration(milliseconds: 200),
//         //                   //   displayFullTextOnTap: true,
//         //                   //   stopPauseOnTap: false,
//         //                   // )
//         // // :
//         // //                   Text(
//         // //                     FunFun.convertNumberToArabic(PriceValFromCore),
//         // //                     style: const TextStyle(
//         // //                       fontSize: 14.0,
//         // //                       fontWeight: FontWeight.bold,
//         // //                     ),
//         // //                   )
//         //                   ,
//         //                 )
//
//                     ),
//
//                     Directionality(
//                         textDirection: TextDirection.ltr,
//                         child: NumericKeyboard(
//                           onKeyboardTap: _onKeyboardTap,
//                           textColor: MyColors.primaryColorLight,
//
//                           rightIcon: const Icon(Icons.arrow_circle_right,color: MyColors.primaryColorLight,size: 32,),
//
//                           rightButtonFn: () {
//
//                             PriceValFromCore = coreMainModelFormData.PriceVal!.toInt().toString();
//                             String modifiedString = '';
//                             print(PriceValFromCore);
//                             if (PriceValFromCore.isNotEmpty) {
//                               modifiedString = PriceValFromCore.substring(0,PriceValFromCore.length-1);
//                             }
//                             print(modifiedString);
//                             PriceValFromCore = modifiedString;
//                             coreMainModelFormData.PriceVal =double.parse( int.parse(PriceValFromCore).toString());
//                             _CorePrice.text = coreMainModelFormData.PriceVal.toString();
//                             if(PriceValFromCore.length<9){
//                               int lenSZ = PriceValFromCore.length;
//                               int c = 9-lenSZ;
//                               PriceValFromCore = FunFun.repeateInsertCharAt("", c, "0") + PriceValFromCore;
//                               print(PriceValFromCore);
//                             } else{
//                               PriceValFromCore=PriceValFromCore;
//                             }
//                             setState(() {
//
//
//                             });
//                           },
//                         )),
//                     ElevatedButton(
//
//                       onPressed: (){
//                         setState(() {});
//                         Navigator.pop(context);
//                       },
//                       child: const Icon(Icons.done,color: Colors.lightBlueAccent,size: 32,),//Text('تم',style:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),),
//                       style:  ElevatedButton.styleFrom(
//                         fixedSize:Size(240,55),
//                         // backgroundColor: MyColors.primaryColor,
//                         backgroundColor: Colors.white,
//                         padding: EdgeInsets.all(5),
//                         textStyle:  TextStyle(fontSize: 24,fontFamily: 'CairoBold',color:  Colors.black    ),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(50)),
//
//
//                       ),
//
//                     )
//                   ],
//                 ),
//               )] ,
//             ),
//             Container(
//               height: MediaQuery.of(context).size.height * 0.4,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
