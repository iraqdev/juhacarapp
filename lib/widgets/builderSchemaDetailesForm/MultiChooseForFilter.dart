 // MultiChooseForFilter 

 import 'package:flutter/material.dart';
 import 'package:juhacar/model/generateMOd/AnyListModel.dart';


 class MultiChooseForFilter extends StatefulWidget {
   final bool haveImage;
   // final List<AnyListModel> selectVal;
   final String token;
   final String title;
   final List<AnyListModel> ListAnyListModel;
   final Function onselectAnyList;
   MultiChooseForFilter({
     Key? key,
     required this.onselectAnyList, required this.token,
     // required this.selectVal,
     required this.ListAnyListModel, required this.haveImage, required this.title,
   }) : super(key: key);

   @override
   State<MultiChooseForFilter> createState() => _ListValueOfPropertyViewWidCusState();
 }

 class _ListValueOfPropertyViewWidCusState extends State<MultiChooseForFilter> {

   String TextFilter='';
   List<AnyListModel> LocListAnyListModel =[] ;
   @override
   void initState() {
     super.initState();
     print('widget ' + widget.ListAnyListModel.length.toString());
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
     return

       Directionality(
         textDirection: TextDirection.rtl,
         child:
         ListView.builder(

           shrinkWrap: true,
           padding: const EdgeInsets.only(
               top: 0, left: 10, right: 10),
           itemCount: LocListAnyListModel.length,
           itemBuilder: (context, index) {
             return InkWell(
               onTap: () {

                 setState(() {
                   LocListAnyListModel[index].isSelect = !LocListAnyListModel[index].isSelect!;

                 });
                 // Navigator.pop(context);
               },
               child:  Column(
                 mainAxisAlignment:
                 MainAxisAlignment.start,
                 crossAxisAlignment:
                 CrossAxisAlignment.end,
                 children: [
                   Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       Checkbox(value: LocListAnyListModel[index].isSelect, onChanged: (vB){


                         setState(() {
                           LocListAnyListModel[index].isSelect=vB;

                         });
                       }),
                       Text(
                         LocListAnyListModel[index].NameVal.toString(),
                         style: const TextStyle(
                             fontWeight: FontWeight.bold,
                             fontSize: 16),
                       ),

                     ],
                   ),
                   const Padding(
                     padding: EdgeInsets.symmetric(
                         horizontal: 5),
                     child: Divider(thickness: 0.3,),
                   )
                 ],
               ),
             );
           },
         ),
       );

   }











 }

