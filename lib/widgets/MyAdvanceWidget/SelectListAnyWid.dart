import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';


class SelectListAnyWid extends StatefulWidget {
   final bool haveImage;
  final String selectVal;
  final String token;
  final List<AnyListModel> ListAnyListModel;
  final Function onselectAnyList;
  SelectListAnyWid({
    Key? key, 
     required this.onselectAnyList, required this.token, required this.selectVal, required this.ListAnyListModel, required this.haveImage,
  }) : super(key: key);

  @override
  State<SelectListAnyWid> createState() => _ListValueOfPropertyViewWidCusState();
}

class _ListValueOfPropertyViewWidCusState extends State<SelectListAnyWid> {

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
                              '${firebaseUploadPublicUrl(LocListAnyListModel[index].ImageInfo!['filename'].toString())}',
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
                    trailing:LocListAnyListModel[index].id.toString().trim() == widget.selectVal.trim()? Icon(Icons.circle,color: Colors.green,):SizedBox(),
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








  // @override
  // Widget build(BuildContext context) {
  //   return
  //     Directionality(
  //       textDirection: TextDirection.rtl,
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           SizedBox(
  //             height: 50,
  //             child: Padding(
  //               padding: const EdgeInsets.all(8.0),
  //               child: TextField(
  //                 controller: _textController,
  //               ),
  //             ),
  //           ),
  //           Expanded(
  //             child:
  //             ListView.builder(
  //               itemCount:LocListAnyListModel.length,
  //
  //               // prototypeItem: ListTile(
  //               //   title: Text(MapListAnyListModel[textProperty]!.first.AValueDescpAr.toString()),
  //               // ),
  //               itemBuilder: (context, index) {
  //                 return ListTile(
  //                   leading:
  //                   //haveImage==true?
  //                   Container(
  //                       alignment: Alignment.center,
  //                       height: 64,
  //                       width: 64,
  //                       child:
  //
  //                       CircleAvatar(
  //                         backgroundColor: Colors.white,
  //                         radius: 40,
  //                         child:
  //
  //
  //                         CircleAvatar(
  //                           backgroundColor: Color(0xFF282828),
  //                           radius: 39,
  //
  //
  //                           // backgroundImage:
  //
  //                           child:ClipOval(child:
  //
  //                           LocListAnyListModel[index].ImageInfo != null ?
  //
  //                           Image.network(
  //                             '${firebaseUploadPublicUrl(LocListAnyListModel[index].ImageInfo!['filename'].toString())}',
  //                             loadingBuilder: (BuildContext context, Widget child,
  //                                 ImageChunkEvent? loadingProgress) {
  //                               if (loadingProgress == null) {
  //                                 return child;
  //                               }
  //                               return Center(
  //                                 child: CircularProgressIndicator(
  //                                   value: loadingProgress.expectedTotalBytes != null
  //                                       ? loadingProgress.cumulativeBytesLoaded /
  //                                       loadingProgress.expectedTotalBytes!
  //                                       : null,
  //                                 ),
  //                               );
  //                             },
  //                             fit: BoxFit.scaleDown,
  //                             errorBuilder: (context, exception, stackTrack) => Icon(
  //                               Icons.error,
  //                               size: 32,
  //                             ),
  //                             height: 40,
  //                             width: 40,
  //                             // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
  //                             headers: {
  //                               'Content-Type': 'application/json; charset=UTF-8',
  //                               'x-auth-token':widget.token.toString(),
  //                             },
  //
  //
  //
  //                           )
  //                               :
  //                           Image.asset("assets/juhacarimg/car.png")
  //                           )
  //                           ,
  //                         )
  //
  //                         ,
  //                       )
  //
  //
  //                   )
  //
  //
  //                   ,
  //                   title: Text(LocListAnyListModel[index].NameVal.toString()),
  //                   trailing:LocListAnyListModel[index].id.toString().trim() == widget.selectVal.trim()? Icon(Icons.circle,color: Colors.green,):SizedBox(),
  //                   onTap:(){
  //                     widget.onselectAnyList(LocListAnyListModel[index]);
  //                   } ,
  //                 );
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //     );
  //
  // }


}
