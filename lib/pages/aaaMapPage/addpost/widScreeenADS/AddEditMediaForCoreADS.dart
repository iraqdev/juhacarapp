// import 'package:emojis/emojis.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
// import 'package:juhacar/model/juhacarModels/StoresModel.dart';
// import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:provider/provider.dart';
//
//
// class AddEdit_Media_SecondScreen extends StatefulWidget {
//   const AddEdit_Media_SecondScreen({Key? key}) : super(key: key);
//
//   @override
//   State<AddEdit_Media_SecondScreen> createState() => _AddEdit_Media_SecondScreenState();
// }
//
// class _AddEdit_Media_SecondScreenState extends State<AddEdit_Media_SecondScreen> {
//
//
//   final TextEditingController _StoresTitle=TextEditingController();
//   final TextEditingController _DepartmentSelected=TextEditingController();
//   final TextEditingController _CategoriesSelected=TextEditingController();
//
//   List<SettingDepartmentModel> ListDepartment =[];
//   List<SettingCategoriesModel> ListCategories =[];
//
//
//   List<SettingCategoriesModel> selectedData=[];
//   List<SettingCategoriesModel> selectedDataTmp=[];//استخدمها لحفظ الاختيارات قبل الضغط على حفظ
//
//   final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
//   late MyUsersApp_Provider myUsersApp_Provider;
//   late GeneralProvider_provider generalProvider;
//   late GSpecialLocalDataProvider gSpecialLocalDataProvider;
//   late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
//
//   int AddEditMode=0;
//   @override
//   void initState() {
//     super.initState();
//     myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//     generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
//     gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//
//     ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
//     ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.toList();
//
//     storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());
//     AddEditMode = generalProvider.viewStoresModelAddEdit;
//     // AddEditMode = generalProvider.viewStoresModelAddEdit;
//     // if(AddEditMode==1){
//
//     // }
//     _StoresTitle.text = storeModel.TitleStore.toString();
//     if(storeModel.DepartmentActive.toString().isNotEmpty){
//
//       SettingDepartmentModel settingDepartmentModel = SettingDepartmentModel.fromMap(storeModel.ListDepartmentActive![0]);
//       ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
//       _DepartmentSelected.text =storeModel.DepartmentActive.toString();
//     }
//     if(storeModel.ListCategories!.length>0){
//       storeModel.ListCategories!.forEach((element) {
//
//         SettingCategoriesModel settingCategoriesModelTmp = new SettingCategoriesModel.fromMap( element);
//
//         selectedData.add(settingCategoriesModelTmp);
//       });
//
//       String dataS="";
//       for(int i=0;i<storeModel.ListCategories!.length;i++){
//         if(i==(storeModel.ListCategories!.length-1))
//           dataS+= '${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i]['CategoriesAr']}';
//         else
//           dataS+= "${Emojis.checkBoxWithCheck} ${storeModel.ListCategories![i]['CategoriesAr']} \n";
//       }
//       _CategoriesSelected.text = dataS;
//     }else{
//       selectedData=[];
//       _CategoriesSelected.text = "";
//     }
//
//
//   }
//
//
//
//
//   @override
//   void dispose() {
//     _StoresTitle.dispose();
//     _DepartmentSelected.dispose();
//     _CategoriesSelected.dispose();
//     print('dispose');
//     super.dispose();
// //
//   }
//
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
//           AddImageContainer(),
//           const AddImageVideoButtons(),
//           const SwitchContainerWithText(),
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
// class AddImageContainer extends StatelessWidget {
//
//   AddImageContainer({Key? key}) : super(key: key);
//   List images=[
//     'https://www.mitsubishicars.com/content/dam/mitsubishi-motors-us/images/siteimages/events/2022-year-end-sales/2022-mitsubishi-outlander-phev-white-desert-m.jpg',
//     'https://thumbor.bigedition.com/bugatti-la-voiture-noire/bGyOiNjik-jH2PL2fDE1dSLb2SQ=/0x261:1080x1072/800x0/filters:quality(80)/granite-web-prod/c5/b5/c5b560876aad4c398006579b25ef75c6.jpeg',
//     'https://www.kia.lk/wp-content/uploads/2023/03/nrio1.png',
//     'https://www.topgear.com/sites/default/files/2022/12/19%20sf90.jpeg',
//     'https://www.topgear.com/sites/default/files/2022/07/2_0.jpg',
//     'https://www.topgear.com/sites/default/files/2022/07/3_0.jpg',
//     'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRViuuHxOTX8TvcC9WNwLfrxvAs_SVeo_SY-8-UvxK25HpOq-M4yTtsyrIdBwLrat7-3fY&usqp=CAU',
//
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         (images.isNotEmpty)?
//         Container(margin: const EdgeInsets.all(10),padding: const EdgeInsets.all(5),height: 200,child: ListView.builder(shrinkWrap: false,reverse: true,itemCount: images.length,scrollDirection: Axis.horizontal,itemBuilder: (context, index) {
//           return  Stack(
//             children: [
//               Container(
//                 margin: const EdgeInsets.all(4),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Image.network(images[index].toString()),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: (){
//
//                   images.removeAt(index);
//
//                 },
//                 child:   Container(
//                   margin: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.25),
//                       shape: BoxShape.circle
//                   ),
//                   child:  const Icon(Icons.clear,color: Colors.white,),
//                 ),
//               )
//             ],
//           ) ;
//         },),):
//         Container(
//           height: 200,
//           width: double.infinity,
//           margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(10),
//               color: ColorsConstant.whiteWithGray),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               SvgPicture.asset(ImageLinksConstant.addImageIcon),
//               Text(
//                 "العناصر المضافة سوف تظهر هنا",
//                 style: TextStyle(color: ColorsConstant.graniteGray),
//               )
//             ],
//           ),
//         ),
//         Container(
//           alignment: Alignment.centerRight,
//           margin: const EdgeInsets.symmetric(horizontal: 20),
//           child: Text("الصور: ${images.length}/10",
//               style: TextStyle(color: ColorsConstant.graniteGray)),
//         )
//       ],
//     );
//   }
// }
//
// class AddImageVideoButtons extends StatelessWidget {
//   const AddImageVideoButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const SizedBox(
//             width: 15,
//           ),
//           Expanded(
//             child:
//             Column(
//               children: [
//                 Container(
//                   alignment: Alignment.center,
//                   height: 62,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: const LinearGradient(
//                         colors: [
//                           Color(0xFF9930BE),
//                           Color(0xFFCA60F1),
//                         ],
//                         begin: FractionalOffset(0.0, 1.0),
//                         end: FractionalOffset(0.0, 0.0),
//                         stops: [0.0, 0.8],
//                         tileMode: TileMode.clamp),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text(
//                         "إضافة فيديو",
//                         style: TextStyle(color: Colors.white, fontSize: 16),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       SvgPicture.asset(
//                         ImageLinksConstant.videoRecIcon,
//                         height: 30,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   alignment: Alignment.topRight,
//                   margin: const EdgeInsets.symmetric(horizontal: 5),
//                   child: Text("الفيديو يزيد من فرص انتشار منشورك",
//                       textDirection: TextDirection.rtl,
//                       style: TextStyle(
//                           fontSize: 12, color: ColorsConstant.graniteGray)),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(
//             width: 12,
//           ),
//           Expanded(
//             child: Column(
//               children: [
//                 Container(
//                   alignment: Alignment.center,
//                   height: 62,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     gradient: const LinearGradient(
//                         colors: [
//                           Colors.black87,
//                           Color(0xFF282828),
//                         ],
//                         begin: FractionalOffset(0.0, 0.0),
//                         end: FractionalOffset(1.0, 0.0),
//                         stops: [0.0, 1.0],
//                         tileMode: TileMode.clamp),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text(
//                         "إضافة صور",
//                         style: TextStyle(color: Colors.white, fontSize: 16),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       SvgPicture.asset(ImageLinksConstant.addImageIcon),
//                     ],
//                   ),
//                 ),
//                 Container(
//                   alignment: Alignment.topRight,
//                   margin: const EdgeInsets.symmetric(horizontal: 5),
//                   child: Text("قم باختيار صور تبين كل جوانب السيارة",
//                       textDirection: TextDirection.rtl,
//                       style: TextStyle(
//                           fontSize: 12, color: ColorsConstant.graniteGray)),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(
//             width: 15,
//           ),
//         ],
//       ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(
//               width: 15,
//             ),
//             Expanded(
//               child:
//               Column(
//                 children: [
//                   Container(
//                     alignment: Alignment.center,
//                     height: 62,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       gradient: const LinearGradient(
//                           colors: [
//                             Color(0xFF9930BE),
//                             Color(0xFFCA60F1),
//                           ],
//                           begin: FractionalOffset(0.0, 1.0),
//                           end: FractionalOffset(0.0, 0.0),
//                           stops: [0.0, 0.8],
//                           tileMode: TileMode.clamp),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text(
//                           "إضافة رييلز",
//                           style: TextStyle(color: Colors.white, fontSize: 16),
//                         ),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         SvgPicture.asset(
//                           ImageLinksConstant.instagramReelIcon,
//                           color: Colors.white,
//                           height: 30,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     alignment: Alignment.topRight,
//                     margin: const EdgeInsets.symmetric(horizontal: 5),
//                     child: Text("الفيديو يزيد من فرص انتشار منشورك",
//                         textDirection: TextDirection.rtl,
//                         style: TextStyle(
//                             fontSize: 12, color: ColorsConstant.graniteGray)),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               width: 12,
//             ),
//             Expanded(
//               child: Column(
//                 children: [
//                   Container(
//                     alignment: Alignment.center,
//                     height: 62,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                       gradient: const LinearGradient(
//                           colors: [
//                             Colors.black87,
//                             Color(0xFF282828),
//                           ],
//                           begin: FractionalOffset(0.0, 0.0),
//                           end: FractionalOffset(1.0, 0.0),
//                           stops: [0.0, 1.0],
//                           tileMode: TileMode.clamp),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text(
//                           "بانوراما 360",
//                           style: TextStyle(color: Colors.white, fontSize: 16),
//                         ),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         SvgPicture.asset(ImageLinksConstant.v360CamIcon,color: Colors.white,),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     alignment: Alignment.topRight,
//                     margin: const EdgeInsets.symmetric(horizontal: 5),
//                     child: Text("قم باختيار صور تبين كل جوانب السيارة",
//                         textDirection: TextDirection.rtl,
//                         style: TextStyle(
//                             fontSize: 12, color: ColorsConstant.graniteGray)),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(
//               width: 15,
//             ),
//           ],
//         )
//       ],);
//   }
// }
//
// class SwitchContainerWithText extends StatelessWidget {
//   const SwitchContainerWithText({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 40,
//       margin: const EdgeInsets.symmetric(horizontal: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//           border: Border.all(color: Colors.blue),
//           borderRadius: BorderRadius.circular(10)),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Switch.adaptive(
//             value: true,
//             onChanged: (v) {},
//             activeColor: Colors.blue,
//           ),
//           const Text("إضافة المنشور الى الريلز الخاص بك"),
//         ],
//       ),
//     );
//   }
// }
