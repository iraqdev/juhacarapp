// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../app_constants/colorsConstant.dart';
// import '../../../../app_constants/image_links_constant.dart';
// import '../../../../../provider/fillter_provider.dart';
//
// class CityRadioButtonWithSearch extends StatelessWidget {
//   const CityRadioButtonWithSearch({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<FilterProvider>(builder: (context, cityProvider, child) {
//       return Column(
//         children: [
//           Directionality(
//             textDirection: TextDirection.rtl,
//             child: Container(
//               height: 36,
//               width: 200,
//               decoration: BoxDecoration(
//                   border: Border.all(
//                       color: ColorsConstant.graniteGray2,
//                       width: 0.5),
//                   borderRadius: BorderRadius.circular(70),
//                   color: ColorsConstant.whiteWithGray),
//               child: TextFormField(
//                 autofocus: true,
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   hintText: 'ابحث عن محافظة',
//                   hintStyle:
//                   TextStyle(color: ColorsConstant.graniteGray2),
//                   contentPadding:
//                   const EdgeInsets.symmetric(vertical: 6),
//                   prefixIcon: Container(
//                     padding: const EdgeInsets.all(9),
//                     child: SvgPicture.asset(
//                         ImageLinksConstant.search,
//                         fit: BoxFit.fitHeight),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             height: MediaQuery.of(context).size.height * 0.64,
//             child: ListView.builder(
//               shrinkWrap: true,
//               itemCount:cityProvider.cityList.length,
//               itemBuilder: (context, index) {
//                 return GestureDetector(
//                   onTap: () {},
//                   child: Container(
//                       alignment: Alignment.centerRight,
//                       height: 31,
//                       margin: const EdgeInsets.only(
//                           left: 30, right: 10),
//                       padding: const EdgeInsets.only(right: 4),
//                       decoration: BoxDecoration(
//                           border: Border(
//                               bottom: BorderSide(
//                                   color: (index == cityProvider.cityList.length)
//                                       ? Colors.transparent
//                                       : ColorsConstant.graniteGray3,
//                                   width: 0.8))),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         crossAxisAlignment:
//                         CrossAxisAlignment.center,
//                         children: [
//                           GestureDetector(
//                             onTap: (){
//                               cityProvider.changeCityIndex(index: index);
//                             },
//                             child: Text(
//                               cityProvider.cityList[index],
//                               style: const TextStyle(
//                                   color: Colors.black, fontSize: 18),
//                             ),
//                           ),
//                           Radio(
//                               value: "$index",
//                               groupValue: cityProvider.citySelectedIndex.toString(),
//                               onChanged: (value){
//
//                                 cityProvider.changeCityIndex(index: int.parse(value!));
//
//
//                               }
//                           )
//                         ],
//                       )),
//                 );
//               },
//             ),
//           )
//         ],
//       );
//     },);
//   }
// }
