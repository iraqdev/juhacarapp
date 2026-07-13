import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/PopupMenuGeneral.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:panorama_viewer/panorama_viewer.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'LikeWidget.dart';
import 'contactWid.dart';



class ImagesSliderReviewer extends StatefulWidget {
  final CoreMainModel coreMainModelFormData;
  const ImagesSliderReviewer({Key? key, required this.coreMainModelFormData}) : super(key: key);

  @override
  State<ImagesSliderReviewer> createState() => _ImagesSliderReviewerState();
}

class _ImagesSliderReviewerState extends State<ImagesSliderReviewer> {
  late CoreMainModel coreMainModelFormData ;





  // final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;



  String token='';
  int AddEditMode = 0;

  int _current = 0;
  PageController pageViewController = PageController();
  final CarouselSliderController _controller = CarouselSliderController();

  List<CoreMediaTable> images = [];

  List<String> _buildImageCandidates(String rawFilenameOrUrl) {
    final raw = rawFilenameOrUrl.trim();
    if (raw.isEmpty) return const [];
    if (raw.startsWith('http://') || raw.startsWith('https://')) {
      return [raw];
    }
    final normalized = raw.replaceAll('\\', '/');
    final parts = normalized.split('/');
    final base = parts.isNotEmpty ? parts.last : normalized;
    final candidates = <String>[
      firebaseUploadPublicUrl(normalized),
      firebaseUploadPublicUrl(base),
      firebaseUploadPublicUrl('cars_ads/$base'),
      firebaseUploadPublicUrl('uploads/cars_ads/$base'),
      firebaseUploadPublicUrl('uploads/$base'),
    ];
    final unique = <String>{};
    return candidates.where((e) => unique.add(e)).toList();
  }

  Image _imageWithFallback({
    required List<String> urls,
    required BoxFit fit,
    required double height,
    required double width,
    int index = 0,
  }) {
    if (urls.isEmpty) {
      return Image.asset(
        'assets/juhacarimg/car.png',
        fit: fit,
        height: height,
        width: width,
      );
    }
    return Image.network(
      urls[index],
      loadingBuilder: (BuildContext context, Widget child,
          ImageChunkEvent? loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                : null,
          ),
        );
      },
      fit: fit,
      height: height,
      width: width,
      errorBuilder: (context, exception, stackTrack) {
        if (index < urls.length - 1) {
          return _imageWithFallback(
            urls: urls,
            fit: fit,
            height: height,
            width: width,
            index: index + 1,
          );
        }
        return Image.asset(
          'assets/juhacarimg/car.png',
          fit: fit,
          height: height,
          width: width,
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    token = myUsersApp_Provider.userApp.token.toString();

    AddEditMode = 2;

    coreMainModelFormData  = widget.coreMainModelFormData;
    images = coreMainModelFormData.ListMedia!.toList();//.where((element) => element.ViewerType=='Image')


    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   for (var imageUrl in images) {
    //     precacheImage(NetworkImage(imageUrl), context);
    //   }
    // });


  }

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return Container(
        height: MediaQuery.of(context).size.height * 0.40,
        color: ColorsConstant.graniteGray,
        alignment: Alignment.center,
        child: const Text(
          'لا توجد وسائط لهذا المنشور',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      );
    }

    return
      //SizedBox(height: 100,child: Text('asd'),);
      Container(
        height: MediaQuery.of(context).size.height * 0.40,
        color: ColorsConstant.graniteGray,
        child: Stack(
        children: [
          CarouselSlider.builder(

            itemCount:images.length,// images.length,
            carouselController: _controller,
            options: CarouselOptions(
              autoPlay: true,
              aspectRatio:  1,//images[_current].aspectRatio!
              viewportFraction: 1,
              height: MediaQuery.of(context).size.height * 0.40,
              enlargeCenterPage: false,
              autoPlayAnimationDuration: const Duration(seconds: 2),
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayCurve: Curves.easeInOutSine,
              onPageChanged: (index, reason) {
                setState(() {
                  _current = index;
                });
              },
              scrollPhysics: const BouncingScrollPhysics(),
            ),
            itemBuilder: (context, index, realIdx) {
              return
                ViewerWidget(images[index]);

            },
          ),


          //SLider doter + Navigator to => Vertical_Viewer_Media
          Positioned(
            bottom: 0.0,
            right: 0, // Align to the left
            // Align to the right
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 50,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      color: Colors.black.withOpacity(0.3)),
                  child: AnimatedSmoothIndicator(
                    activeIndex: _current,
                    count: images.length,
                    effect: ExpandingDotsEffect(
                      dotWidth: 8,
                      dotHeight: 8,
                      spacing: 4,
                      activeDotColor: Colors.white,
                      expansionFactor: 1.1,
                      dotColor: ColorsConstant.graniteGray,
                    ), // your preferred effect
                    onDotClicked: (index) {
                      pageViewController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    },
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  Vertical_Viewer_Media(itsComeFromDetails:true,coreMainModel:  coreMainModelFormData, startIndex: _current,)));
                  },
                  child:   Container(
                    width: 50,height: 50,
                    margin: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(12), // Rounded corners with radius 12
                    ),
                    child:  const Icon(Icons.zoom_out_map_sharp,color: Colors.white,),
                  ),
                )
              ],
            ),
          ),

          //back
          Positioned(
            top: 45,
            right: 0,
            child:
            GestureDetector(
              onTap: () async {
                if(!(myUsersApp_Provider.userApp.role.toString()=='developer' || myUsersApp_Provider.userApp.role.toString()=='FullAdmin'))
                Navigator.of(context).pop();
              },
              child: Padding(
                padding:    const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  crossAxisAlignment:
                  CrossAxisAlignment.center,
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: 64,
                      height: 40,
                      decoration: BoxDecoration(
                          borderRadius:
                          BorderRadius.circular(50),
                          color: Colors.black
                              .withOpacity(0.4)),
                      child: const Icon(
                        CupertinoIcons.arrow_right,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),


                  ],
                ),
              ),
            )
          ),
          //like
          Positioned(
              bottom: 10,
              left: 10,
              child:Row(
                children: [
                  Likewidget(coreMainModel: coreMainModelFormData,),
                  ContactWid( coreMainModel: coreMainModelFormData,),

                ],
              )
          ),
          //feedback PubMenu
          Positioned(
              top: 45,
              left: 10,
              child:
              !checkOwner.checkOwnerByIDForCore(myUsersApp_Provider.userApp,coreMainModelFormData)?
              Row(
                children: [



                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.12,
                        height: 50,
                        // margin: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          // border: Border.all(color:Colors.green),//coreReactUserModel.id.toString().isEmpty? Colors.green:
                          // borderRadius: BorderRadius.circular(10),
                        ),
                        child:Center(
                          child: BuildPopupMenuForFeedBack(
                            context,
                            coreMainModelFormData,
                            colorP: Colors.white
                          ),
                        ),
                      ),
                    ),

                ],
              )
                  :
                  SizedBox.shrink()

          ),
          
        ],
            ),
      );
  }

  Widget ViewerWidget(CoreMediaTable coreMediaTable){

    Widget Wid = Container(
      margin: const EdgeInsets.all(4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child:
        Image.asset('assets/juhacarimg/whitejuhacar.png'),
      ),
    );
    switch (coreMediaTable.ViewerType){
      case 'Image' :{
        final imageCandidates =
            _buildImageCandidates(coreMediaTable.MediaPath!.filename.toString());
        Wid = Container(

          margin: const EdgeInsets.all(4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child:
            coreMediaTable.AddEditMode==1?
            Image.file( coreMediaTable.photoF!):
            _imageWithFallback(
              urls: imageCandidates,
              fit: BoxFit.cover,
              height: (MediaQuery.of(context).size.height *0.55)/2.2,
              width: double.infinity,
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
              child:  VideoGeneralJuhaPlayer(videoUrl: coreMediaTable.MediaPath!.filename.toString(), viewerType: 'Video', initStatus: 1, FilePathOrURLServer: coreMediaTable.AddEditMode,videoFile: coreMediaTable.photoF, token:myUsersApp_Provider.userApp.token.toString() , )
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
              child:  VideoGeneralJuhaPlayer(videoUrl: coreMediaTable.MediaPath!.filename.toString(), viewerType: 'Reels', initStatus: 1, FilePathOrURLServer:coreMediaTable.AddEditMode,videoFile: coreMediaTable.photoF , token:myUsersApp_Provider.userApp.token.toString())
          ),
        );
        break;
      }
      case 'Panorama':{
print('panorama');
print(coreMediaTable.AddEditMode);
// print('${firebaseUploadPublicUrl(coreMediaTable.MediaPath!.filename.toString())}');
        final imageCandidates =
            _buildImageCandidates(coreMediaTable.MediaPath!.filename.toString());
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
                _imageWithFallback(
                  urls: imageCandidates,
                  fit: BoxFit.cover,
                  height: (MediaQuery.of(context).size.height *0.55)/2.2,
                  width: double.infinity,
                ),
                // Image.network(coreMediaTable.MediaPath!.filename.toString()),
              )
          ),
        );

        break;
      }
    }

    return Wid;
  }
}