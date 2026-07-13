import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/AddAds_video_player_screen.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/Vertical_Viewer_Media.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:panorama_viewer/panorama_viewer.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImagesSliderReviewer extends StatefulWidget {
  const ImagesSliderReviewer({Key? key}) : super(key: key);

  @override
  State<ImagesSliderReviewer> createState() => _ImagesSliderReviewerState();
}

class _ImagesSliderReviewerState extends State<ImagesSliderReviewer> {
  late CoreMainModel coreMainModelFormData;

  // final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;

  String token = '';
  int AddEditMode = 0;

  int _current = 0;
  PageController pageViewController = PageController();
  final CarouselSliderController _controller = CarouselSliderController();

  List<CoreMediaTable> images = [];
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //   'https://imageio.forbes.com/specials-images/imageserve/5d35eacaf1176b0008974b54/2020-Chevrolet-Corvette-Stingray/0x0.jpg?format=jpg&crop=4560,2565,x790,y784,safe&width=960',
  //
  // ];

  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    token = myUsersApp_Provider.userApp.token.toString();

    AddEditMode = generalProvider.viewCoreMainModelAddEdit;

    coreMainModelFormData = generalProvider.coreMainModel;
    images = coreMainModelFormData.ListMedia!
        .toList(); //.where((element) => element.ViewerType=='Image')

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
        height: MediaQuery.of(context).size.height * 0.20,
        color: ColorsConstant.graniteGray,
        alignment: Alignment.center,
        child: const Text(
          'لا توجد صور مرفقة',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      );
    }
    return
        //SizedBox(height: 100,child: Text('asd'),);
        Container(
      height: MediaQuery.of(context).size.height * 0.20,
      color: ColorsConstant.graniteGray,
      child: Stack(
        children: [
          CarouselSlider.builder(
            itemCount: images.length,
            carouselController:
                _controller, // Assign CarouselSliderController instance here
            options: CarouselOptions(
              autoPlay: true,
              aspectRatio: 1,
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
              return ViewerWidget(images[index]);
            },
          ),
          // CarouselSlider.builder(
          //
          //   itemCount:images.length,// images.length,
          //   carouselController: _controller,
          //   options: CarouselOptions(
          //     autoPlay: true,
          //     aspectRatio:  1,//images[_current].aspectRatio!
          //     viewportFraction: 1,
          //     height: MediaQuery.of(context).size.height * 0.20,
          //     enlargeCenterPage: false,
          //     autoPlayAnimationDuration: const Duration(seconds: 2),
          //     autoPlayInterval: const Duration(seconds: 4),
          //     autoPlayCurve: Curves.easeInOutSine,
          //     onPageChanged: (index, reason) {
          //       setState(() {
          //         _current = index;
          //       });
          //     },
          //     scrollPhysics: const BouncingScrollPhysics(),
          //   ),
          //   itemBuilder: (context, index, realIdx) {
          //     return
          //       ViewerWidget(images[index]);
          //   },
          // ),
          Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => Vertical_Viewer_Media(
                            itsComeFromDetails: false,
                            coreMainModel: coreMainModelFormData,
                            startIndex: _current,
                          )));
                },
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      shape: BoxShape.circle),
                  child: const Icon(
                    Icons.zoom_out_map_sharp,
                    color: Colors.white,
                  ),
                ),
              )),
          Positioned(
            bottom: 20.0,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(40)),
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
                )
              ],
            ),
          ),
          // Positioned(
          //   top: 40,
          //   right: 15,
          //   child: IconButton(
          //     onPressed: () {},
          //     icon: const Icon(
          //       Icons.arrow_forward,
          //       size: 30,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget ViewerWidget(CoreMediaTable coreMediaTable) {
    Widget Wid = Container(
      margin: const EdgeInsets.all(4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset('assets/juhacarimg/whitejuhacar.png'),
      ),
    );
    switch (coreMediaTable.ViewerType) {
      case 'Image':
        {
          Wid = Container(
            margin: const EdgeInsets.all(4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: coreMediaTable.AddEditMode == 1
                  ? Image.file(coreMediaTable.photoF!)
                  : Image.network(
                      // coreMediaTable.MediaPath!.filename.toString()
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
                      height: (MediaQuery.of(context).size.height * 0.55) / 2.2,
                      width: double.infinity,
                      // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                      headers: {
                        'Content-Type': 'application/json; charset=UTF-8',
                        'x-auth-token':
                            myUsersApp_Provider.userApp.token.toString(),
                      },
                    ),
            ),
          );
          break;
        }
      case 'Video':
        {
          Wid = Container(
            margin: const EdgeInsets.all(4),
            width: MediaQuery.of(context).size.width - 40,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: VideoGeneralJuhaPlayer(
                  videoUrl: coreMediaTable.MediaPath!.filename.toString(),
                  viewerType: 'Video',
                  initStatus: 1,
                  FilePathOrURLServer: coreMediaTable.AddEditMode,
                  videoFile: coreMediaTable.photoF,
                  token: myUsersApp_Provider.userApp.token.toString(),
                )),
          );
          break;
        }
      case 'Reels':
        {
          Wid = Container(
            margin: const EdgeInsets.all(4),
            // height: 216,
            width: 121,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: VideoGeneralJuhaPlayer(
                    videoUrl: coreMediaTable.MediaPath!.filename.toString(),
                    viewerType: 'Reels',
                    initStatus: 1,
                    FilePathOrURLServer: coreMediaTable.AddEditMode,
                    videoFile: coreMediaTable.photoF,
                    token: myUsersApp_Provider.userApp.token.toString())),
          );
          break;
        }
      case 'Panorama':
        {
          Wid = Container(
            margin: const EdgeInsets.all(4),
            width: MediaQuery.of(context).size.width - 40,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: PanoramaViewer(
                  // key: _panoKey,
                  // animSpeed: 0.1,
                  child: coreMediaTable.AddEditMode == 1
                      ? Image.file(coreMediaTable.photoF!)
                      : Image.network(
                          '${firebaseUploadPublicUrl(coreMediaTable.MediaPath!.filename.toString())}',
                          loadingBuilder: (BuildContext context, Widget child,
                              ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                          fit: BoxFit.cover,
                          errorBuilder: (context, exception, stackTrack) =>
                              Icon(
                            Icons.error,
                            size: 32,
                          ),
                          // height: 114,
                          height:
                              (MediaQuery.of(context).size.height * 0.55) / 2.2,
                          width: double.infinity,
                          // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token':
                                myUsersApp_Provider.userApp.token.toString(),
                          },
                        ),
                  // Image.network(coreMediaTable.MediaPath!.filename.toString()),
                )),
          );

          break;
        }
    }

    return Wid;
  }
}
