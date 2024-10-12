 // SingleChoose

 import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/convertStringToHixInt.dart';
 import 'package:juhacar/constants/global_variables.dart';
 import 'package:juhacar/model/generateMOd/AnyListModel.dart';


 class SingleChoose extends StatefulWidget {

   final bool itsGrid;
   final bool itsColor;
   final bool haveImage;

   final String token;
   final List<AnyListModel> ListAnyListModel;
   final Function onselectAnyList;
   SingleChoose({
     Key? key,
     required this.onselectAnyList, required this.token,   required this.ListAnyListModel, required this.haveImage, required this.itsGrid, required this.itsColor,
   }) : super(key: key);

   @override
   State<SingleChoose> createState() => _ListValueOfPropertyViewWidCusState();
 }

 class _ListValueOfPropertyViewWidCusState extends State<SingleChoose> {

   String TextFilter='';
   List<AnyListModel> LocListAnyListModel =[] ;
   @override
   void initState() {
     super.initState();
     LocListAnyListModel = widget.ListAnyListModel.toList()   ;
     _textController.addListener((){
       //here you have the changes of your textfield
       print("value 2: ${_textController.text}");
       //use setState to rebuild the widget
       setState(() {
         TextFilter=_textController.text;
         if(TextFilter.trim().length>0){
           LocListAnyListModel =  LocListAnyListModel.where(
                   (element)   => element.FilterVal.toString().trim().toLowerCase().contains(TextFilter.trim().toLowerCase())).toList();
         }else{
           LocListAnyListModel = widget.ListAnyListModel.toList() ;
         }

       });
     });
   }
   var _textController = TextEditingController();

   @override
   void dispose() {
     // Clean up the controller when the Widget is disposed
     _textController.dispose();
     super.dispose();
   }

   @override
   Widget build(BuildContext context) {
     final double width = MediaQuery.of(context).size.width;
     final double height = MediaQuery.of(context).size.height;
     return
       Directionality(
         textDirection: TextDirection.rtl,
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             SizedBox(
               height: 50,
               child: Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: TextField(
                   controller: _textController,
                 ),
               ),
             ),
             Expanded(
               child:
             widget.itsGrid==true?
             itemColorGrid(width)
             :
             ListView.builder(
                 itemCount:LocListAnyListModel.length,

                 // prototypeItem: ListTile(
                 //   title: Text(MapListAnyListModel[textProperty]!.first.AValueDescpAr.toString()),
                 // ),
                 itemBuilder: (context, index) {
                   return ListTile(
                     leading:
                     //haveImage==true?
                     Container(
                         alignment: Alignment.center,
                         height: 64,
                         width: 64,
                         child:

                         CircleAvatar(
                           backgroundColor: Colors.white,
                           radius: 40,
                           child:


                           CircleAvatar(
                             backgroundColor: Color(0xFF282828),
                             radius: 39,


                             // backgroundImage:

                             child:ClipOval(child:

                             LocListAnyListModel[index].ImageInfo != null ?

                             Image.network(
                               '$imageload${LocListAnyListModel[index].ImageInfo!['filename'].toString()}',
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
                               fit: BoxFit.scaleDown,
                               errorBuilder: (context, exception, stackTrack) => Icon(
                                 Icons.error,
                                 size: 32,
                               ),
                               height: 40,
                               width: 40,
                               // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                               headers: {
                                 'Content-Type': 'application/json; charset=UTF-8',
                                 'x-auth-token':widget.token.toString(),
                               },



                             )
                                 :
                             Image.asset("assets/juhacarimg/car.png")
                             )
                             ,
                           )

                           ,
                         )


                     )


                     ,
                     title: Text(LocListAnyListModel[index].NameVal.toString()),
                     trailing:LocListAnyListModel[index].isSelect==true? Icon(Icons.circle,color: Colors.green,):SizedBox(),
                     onTap:(){
                       widget.onselectAnyList(LocListAnyListModel[index]);
                     } ,
                   );
                 },
               ),
             ),
           ],
         ),
       );

   }


   Widget itemColorGrid(double width) {
       int count = LocListAnyListModel.length;
       int itemsPerRow = 3;
       double ratio = 1 / 1;
     const double horizontalPadding = 0;
     final double calcHeight = ((width / itemsPerRow) - (horizontalPadding)) * (count / itemsPerRow).ceil() * (1 / ratio);
     return SizedBox(
       width: width,
       height: calcHeight,
       child: GridView.builder(
         padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
         itemCount: count,
         // physics: const NeverScrollableScrollPhysics(),
         shrinkWrap: true,
         gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
             mainAxisSpacing: 0,
             crossAxisSpacing: 0,
             crossAxisCount: itemsPerRow,
             childAspectRatio: ratio),
         itemBuilder: (context, index) {
           return
             InkWell(
               onTap: (){
                 widget.onselectAnyList(LocListAnyListModel[index]);
               },
               child: Container(
                 width: 56.05,
                 height: 82,
                 padding: const EdgeInsets.only(
                   top: 1,
                   left: 1,
                   right: 1.05,
                   bottom: 2,
                 ),
                 decoration:
                 BoxDecoration(
                   boxShadow: [
                     BoxShadow(
                       color: Color(0x19000000),
                       blurRadius: 24,
                       offset: Offset(1, 6),
                       spreadRadius: 0,
                     )
                   ],
                 ),
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   mainAxisAlignment: MainAxisAlignment.center,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     Container(
                       padding: const EdgeInsets.only(top: 2, left: 2, right: 2, bottom: 7),
                       decoration: ShapeDecoration(
                         color: Color(0xFFF7F7F7),
                         shape: RoundedRectangleBorder(
                           side: BorderSide(
                             width: 1,
                             strokeAlign: BorderSide.strokeAlignCenter,
                             color: Color(0xFF0A84FF),
                           ),
                           borderRadius: BorderRadius.circular(10),
                         ),
                       ),
                       child: Column(
                         mainAxisSize: MainAxisSize.min,
                         mainAxisAlignment: MainAxisAlignment.start,
                         crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           Container(
                             width: 100,
                             height: 50,
                             decoration: ShapeDecoration(
                               // color: Color(0xFF00A7E1),
                               color: Color(hexToInteger(LocListAnyListModel[index].OtherValue.toString().replaceAll("#", "FF"))),
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadius.circular(10),
                               ),
                               shadows: [
                                 BoxShadow(
                                   color: Color(0x26000000),
                                   blurRadius: 8,
                                   offset: Offset(0, 4),
                                   spreadRadius: 0,
                                 )
                               ],
                             ),
                           ),
                           const SizedBox(height: 4),
                           Padding(
                             padding: const EdgeInsets.all(8.0),
                             child: Text(
                              LocListAnyListModel[index].NameVal.toString(),
                               textAlign: TextAlign.right,
                               style: TextStyle(
                                 color: Color(0xFF606060),
                                 fontSize: 14,
                                 fontFamily: 'Cairo',
                                 fontWeight: FontWeight.w400,
                                 height: 0.08,
                               ),
                             ),
                           ),
                         ],
                       ),
                     ),
                   ],
                 ),
               ),
             );
         },
       ),
     );
   }
   Widget itemGrid(double width) {
     const int count = 16;
     const int itemsPerRow = 2;
     const double ratio = 1 / 1;
     const double horizontalPadding = 0;
     final double calcHeight = ((width / itemsPerRow) - (horizontalPadding)) *
         (count / itemsPerRow).ceil() *
         (1 / ratio);
     return SizedBox(
       width: width,
       height: calcHeight,
       child: GridView.builder(
         padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
         itemCount: count,
         physics: const NeverScrollableScrollPhysics(),
         shrinkWrap: true,
         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
             mainAxisSpacing: 0,
             crossAxisSpacing: 0,
             crossAxisCount: itemsPerRow,
             childAspectRatio: ratio),
         itemBuilder: (context, index) {
           return SizedBox(
             child: Card(
               clipBehavior: Clip.hardEdge,
               child: Column(
                 children: [
                   Expanded(
                       child: Image.network(
                           "https://picsum.photos/200?${DateTime.now().millisecondsSinceEpoch.toString()}")),
                   const Padding(
                     padding: EdgeInsets.symmetric(horizontal: 4.0),
                     child: Text(
                       "Lorem Ipsum is a dummy text, lorem ipsum",
                       maxLines: 3,
                       overflow: TextOverflow.ellipsis,
                       style:
                       TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                       textAlign: TextAlign.start,
                     ),
                   ),
                 ],
               ),
             ),
           );
         },
       ),
     );
   }
   Widget gridViewWid(){
     return  GridView(
       padding: EdgeInsets.fromLTRB(
         0,
         20,
         0,
         20,
       ),
       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
         crossAxisCount: 4,
         crossAxisSpacing: 10,
         mainAxisSpacing: 10,
         childAspectRatio: 1,
       ),
       shrinkWrap: true,
       scrollDirection: Axis.vertical,
       children: [
         Container(
           width: 56.05,
           height: 82,
           padding: const EdgeInsets.only(
             top: 1,
             left: 1,
             right: 1.05,
             bottom: 2,
           ),
           decoration:
           BoxDecoration(
             boxShadow: [
               BoxShadow(
                 color: Color(0x19000000),
                 blurRadius: 24,
                 offset: Offset(1, 6),
                 spreadRadius: 0,
               )
             ],
           ),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               Container(
                 padding: const EdgeInsets.only(top: 2, left: 2, right: 2, bottom: 7),
                 decoration: ShapeDecoration(
                   color: Color(0xFFF7F7F7),
                   shape: RoundedRectangleBorder(
                     side: BorderSide(
                       width: 1,
                       strokeAlign: BorderSide.strokeAlignCenter,
                       color: Color(0xFF0A84FF),
                     ),
                     borderRadius: BorderRadius.circular(10),
                   ),
                 ),
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   mainAxisAlignment: MainAxisAlignment.start,
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     Container(
                       width: 50,
                       height: 50,
                       decoration: ShapeDecoration(
                         color: Color(0xFF00A7E1),
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(10),
                         ),
                         shadows: [
                           BoxShadow(
                             color: Color(0x26000000),
                             blurRadius: 8,
                             offset: Offset(0, 4),
                             spreadRadius: 0,
                           )
                         ],
                       ),
                     ),
                     const SizedBox(height: 4),
                     Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: Text(
                         'سمائي',
                         textAlign: TextAlign.right,
                         style: TextStyle(
                           color: Color(0xFF606060),
                           fontSize: 14,
                           fontFamily: 'Cairo',
                           fontWeight: FontWeight.w400,
                           height: 0.08,
                         ),
                       ),
                     ),
                   ],
                 ),
               ),
             ],
           ),
         ),


       ],
     );
   }





 


 }
