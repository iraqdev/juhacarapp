// import 'package:emojis/emojis.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
// import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
// import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingSchemaDetailsModel.dart';
// import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
// import 'package:juhacar/model/juhacarModels/StoresModel.dart';
// import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
// import 'package:juhacar/provider/GeneralProvider_provider.dart';
// import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
// import 'package:juhacar/provider/MyUsersApp_Provider.dart';
// import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
// import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
// import 'package:provider/provider.dart';
//
// class AddMediaForCoreADSAllType extends StatefulWidget {
//   const AddMediaForCoreADSAllType({Key? key}) : super(key: key);
//
//   @override
//   State<AddMediaForCoreADSAllType> createState() => _AddMediaForCoreADSAllTypeState();
// }
//
// class _AddMediaForCoreADSAllTypeState extends State<AddMediaForCoreADSAllType> {
//
//   late CoreMainModel coreMainModelFormData ;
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
//   late SettingSchemaModel settingSchemaModel;// = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
//   List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
//
//   Map<String,List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =  {};
//   List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];
//
//
//   String token='';
//   int AddEditMode = 0;
//   @override
//   void initState() {
//     super.initState();
//     myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
//     token = myUsersApp_Provider.userApp.token.toString();
//     generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
//     gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//     globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
//     ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
//
//     storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());
//     AddEditMode = generalProvider.viewCoreMainModelAddEdit;
//
//     SettingDepartmentModel settingDepartmentModel = SettingDepartmentModel.fromMap(storeModel.ListDepartmentActive![0]);
//     ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();
//
//     coreMainModelFormData         = generalProvider.coreMainModel;
//
//     settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.CategurayId == coreMainModelFormData.CategoryId.toString() && element.OperationId == 'supply' && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
//     lATitlePropertyForAllAppModel = gSpecialLocalDataProvider.lATitlePropertyForAllAppModel;
//     // lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.lAValuePropertyForAllAppModel;
//     mapListAValuePropertyForAll   = gSpecialLocalDataProvider.mapListAValuePropertyForAll;
//
//
//   }
//
//
//
//
//   @override
//   void dispose() {
//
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
//           ViewImageContainer(),
//           AddVideoButtons(),
//           AddReelsButtons(),
//           SwitchContainerWithText(),
//           AddImageButtons(),
//           AddPanoramaButtons(),
//           AddArchiveMediaButtons(),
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
// class ViewImageContainer extends StatelessWidget {
//
//   ViewImageContainer({Key? key}) : super(key: key);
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
//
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
//                   child:
//                   Image.network(images[index].toString()),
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
//
//
// class AddVideoButtons extends StatelessWidget {
//   const AddVideoButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width: double.infinity,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: ShapeDecoration(
//             gradient: LinearGradient(
//               begin: Alignment(0.00, -1.00),
//               end: Alignment(0, 1),
//               colors: [
//                 Color(0xFFCA60F1),
//                 Color(0xFF9930BE),
//               ],
//             ),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//           ),
//           child:
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 'فيديو',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.videoRecIcon,fit: BoxFit.cover,),//addVideo2Icon
//
//               ),
//             ],
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 18.0),
//               child: Text('الفيديو يزيد من فرص انتشار منشورك'),
//             ),
//           ],
//         ),
//       ],);
//   }
// }
//
// class AddReelsButtons extends StatelessWidget {
//   const AddReelsButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width: double.infinity,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//           decoration: ShapeDecoration(
//             gradient: LinearGradient(
//               end: Alignment(-0.99, -0.11),
//               begin: Alignment(0.99, 0.11),
//               colors: [
//                 Color(0xFFFE6267),
//                 Color(0xFFDF0C7A),
//               ],
//             ),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//           ),
//           child:
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 'ريلز',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.recordIcon,color: Colors.white,fit: BoxFit.cover,),
//
//               ),
//             ],
//           ),
//         ),
//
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
//       margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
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
//
// class AddImageButtons extends StatelessWidget {
//   const AddImageButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width: double.infinity,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: ShapeDecoration(
//             color: Colors.white,
//             shape: RoundedRectangleBorder(
//               side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             shadows: [
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 12,
//                 offset: Offset(-3, 4),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 22,
//                 offset: Offset(-14, 17),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x05000000),
//                 blurRadius: 30,
//                 offset: Offset(-31, 38),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 35,
//                 offset: Offset(-56, 68),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 39,
//                 offset: Offset(-87, 107),
//                 spreadRadius: 0,
//               )
//             ],
//           ),
//           child:   Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 'صور',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.black54,
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.addImageslist,color: Colors.green, fit: BoxFit.cover,),
//
//               ),
//             ],
//           ),
//
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 18.0),
//               child: Text('قم باختيار صور تبين كل جوانب السيارة'),
//             ),
//           ],
//         ),
//       ],);
//   }
// }
//
// class AddPanoramaButtons extends StatelessWidget {
//   const AddPanoramaButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width: double.infinity,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           decoration: ShapeDecoration(
//             color: Colors.white,
//             shape: RoundedRectangleBorder(
//               side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             shadows: [
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 12,
//                 offset: Offset(-3, 4),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 22,
//                 offset: Offset(-14, 17),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x05000000),
//                 blurRadius: 30,
//                 offset: Offset(-31, 38),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 35,
//                 offset: Offset(-56, 68),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 39,
//                 offset: Offset(-87, 107),
//                 spreadRadius: 0,
//               )
//             ],
//           ),
//           child:   Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 'بانوراما',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.black54,
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.panoramaMedia,  fit: BoxFit.cover,),
//
//               ),
//             ],
//           ),
//
//         ),
//
//
//       ],);
//   }
// }
//
// class AddArchiveMediaButtons extends StatelessWidget {
//   const AddArchiveMediaButtons({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return
//       Column(children: [
//         Container(
//           width: double.infinity,
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//           decoration: ShapeDecoration(
//             color: Colors.white,
//             shape: RoundedRectangleBorder(
//               side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             shadows: [
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 12,
//                 offset: Offset(-3, 4),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x07000000),
//                 blurRadius: 22,
//                 offset: Offset(-14, 17),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x05000000),
//                 blurRadius: 30,
//                 offset: Offset(-31, 38),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 35,
//                 offset: Offset(-56, 68),
//                 spreadRadius: 0,
//               ),
//               BoxShadow(
//                 color: Color(0x00000000),
//                 blurRadius: 39,
//                 offset: Offset(-87, 107),
//                 spreadRadius: 0,
//               )
//             ],
//           ),
//           child:   Row(
//             mainAxisSize: MainAxisSize.min,
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(
//                 'من الارشيف',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.black54,
//                   fontSize: 16,
//                   fontFamily: 'Cairo',
//                   fontWeight: FontWeight.w600,
//                   height: 0.07,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 width: 32,
//                 height: 32,
//                 // clipBehavior: Clip.antiAlias,
//                 // decoration: BoxDecoration(),
//                 child: SvgPicture.asset(ImageLinksConstant.archiveMedia , fit: BoxFit.cover,),
//
//               ),
//             ],
//           ),
//
//         ),
//
//
//       ],);
//   }
// }
//
