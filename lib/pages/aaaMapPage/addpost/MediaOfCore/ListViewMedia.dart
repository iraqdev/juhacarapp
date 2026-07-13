 // ListViewMedia
 import 'package:flutter/material.dart';
 import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/constants/global_variables.dart';
 import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
 import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
 import 'package:juhacar/provider/MyUsersApp_Provider.dart';
 import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
 import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
 import 'package:provider/provider.dart';
 import 'package:panorama_viewer/panorama_viewer.dart';

import 'Vertical_Viewer_Media.dart';
 class ListViewMedia extends StatefulWidget {
   final CoreMainModel coreMainModelFormData;
   final Function onClear;
   final int length_media;
   final Widget? additionalWidget; // Optional widget parameter

   const ListViewMedia({
     Key? key,
     required this.coreMainModelFormData,
     required this.onClear,
     this.length_media = 7,
     this.additionalWidget, // Initialize here
   }) : super(key: key);

   @override
   State<ListViewMedia> createState() => _ListViewMediaState();
 }

class _ListViewMediaState extends State<ListViewMedia> {

  final ScrollController _scrollController = ScrollController();
  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    try{
      print('list media length ${widget.coreMainModelFormData.ListMedia!.length}');
    }catch(exp){
      print('list media ${exp.toString()}');
    }
    Future.delayed(Duration(milliseconds: 300),(){
      if   (widget.coreMainModelFormData.ListMedia != null && widget.coreMainModelFormData.ListMedia!.length>0){
        _addItem();
      }
    });

  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _addItem() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // قم بعملياتك هنا بعد التأكد من أن ScrollController قد تم إرفاقه
      if (_scrollController.hasClients) {
        // يمكنك الوصول إلى _scrollController.position هنا
        // Scroll to the last item with animation
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 50.0, // Adjust this value as needed
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

  }


   @override
   Widget build(BuildContext context) {
     Future.delayed(Duration(milliseconds: 300),(){
       if   (widget.coreMainModelFormData.ListMedia != null && widget.coreMainModelFormData.ListMedia!.length>0){
         _addItem();
       }

     });
     return Column(
       children: [
         (widget.coreMainModelFormData.ListMedia != null && widget.coreMainModelFormData.ListMedia!.length>0)?
             // عرض قاذمة الصور
         Container(
           margin: const EdgeInsets.all(10),
           padding: const EdgeInsets.all(5),
           height: 200,
           child:
           ListView.builder(
                      shrinkWrap: false,
                      reverse: true,
                      controller: _scrollController,
                      itemCount:widget.additionalWidget !=null? widget.coreMainModelFormData.ListMedia!.length+1:widget.coreMainModelFormData.ListMedia!.length,
                      scrollDirection: Axis.horizontal,
                        itemBuilder: (context, indexData) {
                        int index =widget.additionalWidget !=null? indexData-1:indexData;
                        if(widget.additionalWidget !=null && indexData==0){
                          return widget.additionalWidget;
                        }
                             return  Stack(
                               children: [
                                  ViewerWidget(widget.coreMainModelFormData.ListMedia![index]),

                                 Positioned(
                                     top:10,
                                     left:10,
                                     child:
                                     GestureDetector(
                                   onTap: (){
                                      widget.onClear(widget.coreMainModelFormData.ListMedia![index]);
                                   },
                                   child:   Container(
                                     margin: const EdgeInsets.all(10),
                                     decoration: BoxDecoration(
                                         color: Colors.black.withOpacity(0.4),
                                         shape: BoxShape.circle
                                     ),
                                     child:  const Icon(Icons.clear,color: Colors.white,),
                                   ),
                                 )),
                                 Positioned(
                                     top:10,
                                     right:10,
                                     child:
                                     GestureDetector(
                                       onTap: (){
                                         Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  Vertical_Viewer_Media(itsComeFromDetails:false,coreMainModel:  widget.coreMainModelFormData, startIndex: index,)));
                                       },
                                       child:   Container(
                                         margin: const EdgeInsets.all(10),
                                         decoration: BoxDecoration(
                                             color: Colors.black.withOpacity(0.4),
                                             shape: BoxShape.circle
                                         ),
                                         child:  const Icon(Icons.zoom_out_map_sharp,color: Colors.white,),
                                       ),
                                     )
                                 )
                                 //Vertical_Viewer_Media
                               ],
                             ) ;
                           },
                        )
           ,)
             :
             //عند فراغ السلة
         Container(
           height: 200,
           width: double.infinity,
           margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
           decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(10),
               color: ColorsConstant.whiteWithGray),
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             crossAxisAlignment: CrossAxisAlignment.center,
             children: [
               SvgPicture.asset(ImageLinksConstant.addImageIcon),
               Text(
                 "العناصر المضافة سوف تظهر هنا",
                 style: TextStyle(color: ColorsConstant.graniteGray),
               )
             ],
           ),
         ),
         // Container(
         //   alignment: Alignment.centerRight,
         //   margin: const EdgeInsets.symmetric(horizontal: 20),
         //   child: Text("الملفات :  ${widget.coreMainModelFormData.ListMedia!.length}/${widget.length_media}",
         //       style: TextStyle(color: ColorsConstant.graniteGray)),
         // )
       ],
     );
   }


   // final GlobalKey<PanoramaState> _panoKey = GlobalKey();

   // void zoomIn() {
   //   final currentState = _panoKey.currentState;
   //   if (currentState != null) {
   //     final currentZoom = currentState.scene!.camera.zoom;
   //     currentState.setZoom(currentZoom + 0.3);
   //   }
   // }
   //
   // void zoomOut() {
   //   final currentState = _panoKey.currentState;
   //   if (currentState != null) {
   //     final currentZoom = currentState.scene!.camera.zoom;
   //     currentState.setZoom(currentZoom - 0.3);
   //   }
   // }

   Widget ViewerWidget(CoreMediaTable coreMediaTable){

     Widget Wid = Container(
       width: 200,
       margin: const EdgeInsets.all(4),
       child: ClipRRect(
         borderRadius: BorderRadius.circular(10),
         child:
         Image.asset('assets/juhacarimg/whitejuhacar.png'),
       ),
     );
     try{
       switch (coreMediaTable.ViewerType){
         case 'Image' :{
           Wid =
               Container(
             margin: const EdgeInsets.all(4),
             child: ClipRRect(
               borderRadius: BorderRadius.circular(10),
               child:
               coreMediaTable.AddEditMode==1?
               Image.file( coreMediaTable.photoF!):
               Image.network(
                 '${firebaseUploadPublicUrl(coreMediaTable.MediaPath!.filename.toString())}',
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
                 fit: BoxFit.cover,
                 errorBuilder: (context, exception, stackTrack) => Icon(
                   Icons.error,
                   size: 32,
                 ),
                 // height: 114,
                 // height:(MediaQuery.of(context).size.height *0.55)/2.2,
                 // width: double.infinity,
                 // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                 headers: {
                   'Content-Type': 'application/json; charset=UTF-8',
                   'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                 },
               ),
             ),
           );
           break;

         }
         case 'Video': {
           Wid = Container(
             margin: const EdgeInsets.all(4),
             width: MediaQuery.of(context).size.width-40,
             child: ClipRRect(
                 borderRadius: BorderRadius.circular(10),
                 child:  VideoGeneralJuhaPlayer(videoUrl: coreMediaTable.MediaPath!.filename.toString(), viewerType: 'Video', initStatus: 1, FilePathOrURLServer: coreMediaTable.AddEditMode,videoFile: coreMediaTable.photoF,token: myUsersApp_Provider.userApp.token.toString(), )
             ),
           );
           break;
         }
         case 'Reels' : {


           Wid = Container(
             margin: const EdgeInsets.all(4),
             // height: 216,
             width: 121,
             child: ClipRRect(
                 borderRadius: BorderRadius.circular(10),
                 child:  VideoGeneralJuhaPlayer(videoUrl: coreMediaTable.MediaPath!.filename.toString(), viewerType: 'Reels', initStatus: 1, FilePathOrURLServer:coreMediaTable.AddEditMode,videoFile: coreMediaTable.photoF,token: myUsersApp_Provider.userApp.token.toString(), )
             ),
           );
           break;
         }
         case 'Panorama':{
           print('view in list ${coreMediaTable.AddEditMode}');
           Wid = Container(
             margin: const EdgeInsets.all(4),
             width: MediaQuery.of(context).size.width-40,
             child: ClipRRect(
                 borderRadius: BorderRadius.circular(10),
                 child: PanoramaViewer(
                   // key: _panoKey,
                   // animSpeed: 0.1,
                   child:
                   coreMediaTable.AddEditMode==1?
                   Image.file( coreMediaTable.photoF!):
                   Image.network(
                     '${firebaseUploadPublicUrl(coreMediaTable.MediaPath!.filename.toString())}',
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
                     fit: BoxFit.cover,
                     errorBuilder: (context, exception, stackTrack) => Icon(
                       Icons.error,
                       size: 32,
                     ),
                     // height: 114,
                     // height:(MediaQuery.of(context).size.height *0.55)/2.2,
                     // width: double.infinity,
                     // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                     headers: {
                       'Content-Type': 'application/json; charset=UTF-8',
                       'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                     },),
                   // Image.network(coreMediaTable.MediaPath!.filename.toString()),
                 )
             ),
           );

           break;
         }
       }
     }catch(exp){
       print('test type ${exp.toString()}');
     }


     return Wid;
   }
 }
