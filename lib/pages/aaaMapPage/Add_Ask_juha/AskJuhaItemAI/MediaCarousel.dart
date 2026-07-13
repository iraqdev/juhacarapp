import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:panorama_viewer/panorama_viewer.dart';
import 'package:provider/provider.dart';

class ImageCarousel extends StatefulWidget {

  final  CoreMainModel coreMainModelFormData ;

  ImageCarousel({ Key? key,
     required this.coreMainModelFormData});

  @override
  _ImageCarouselState createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.coreMainModelFormData.ListMedia ==null || widget.coreMainModelFormData.ListMedia!.isEmpty) {
      return SizedBox.shrink();
    }

    return Container(
      height: 150,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          ListView.builder(
            shrinkWrap: false,
            reverse: false,
            itemCount: widget.coreMainModelFormData.ListMedia!.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return  Stack(
                children: [
                  ViewerWidget(widget.coreMainModelFormData.ListMedia![index]),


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
          ),
          widget.coreMainModelFormData.ListMedia!.length>1?
          Positioned(
            bottom: 10,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${_currentPage + 1} / ${widget.coreMainModelFormData.ListMedia!.length}',
                style: TextStyle(color: Colors.white),
              ),
            ),
          )
          :
          SizedBox.shrink(),
        ],
      ),
    );
  }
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
