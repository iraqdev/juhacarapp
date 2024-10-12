
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


import '../../app_constants/image_links_constant.dart';
import '../../app_constants/localData.dart';
import 'gallery_screen.dart';

class CameraReelsScreen extends StatefulWidget {
  const CameraReelsScreen({Key? key}) : super(key: key);

  @override
  State<CameraReelsScreen> createState() => _CameraReelsScreenState();
}

class _CameraReelsScreenState extends State<CameraReelsScreen> {
  bool showFocusCircle = false;


  bool isFront=false;
  @override
  void initState() {



    super.initState();
    controller = CameraController(LocalData.cameras![selectedCamera], ResolutionPreset.max);
    controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {

      });
    }).catchError((Object e) {
      if (e is CameraException) {
        switch (e.code) {
          case 'CameraAccessDenied':
          // Handle access errors here.
            break;
          default:
          // Handle other errors here.
            break;
        }
      }
    });
  }

  late CameraController controller; //To control the camera
  late Future<void>
  _initializeControllerFuture; //Future to wait until camera initializes
  int selectedCamera = 0;
  List<File> capturedImages = [];
  double x = 0;
  double y = 0;
  changeCamera(index){

      controller = CameraController(
        // Get a specific camera from the list of available cameras.
        LocalData.cameras![index],
        // Define the resolution to use.
        ResolutionPreset.max
        ,
      );
    _initializeControllerFuture = controller.initialize();
      controller.initialize().then((_) {
        if (!mounted) {
          return;
        }
        setState(() {

        });
      }).catchError((Object e) {
        if (e is CameraException) {
          switch (e.code) {
            case 'CameraAccessDenied':
            // Handle access errors here.
              break;
            default:
            // Handle other errors here.
              break;
          }
        }
      });
    controller.setFlashMode(FlashMode.auto);

  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {


    if (!controller.value.isInitialized) {

      return Container(color: Colors.black,width: MediaQuery.of(context).size.width,height:  MediaQuery.of(context).size.height,);
    }else{
      final mediaSize = MediaQuery.of(context).size;
      final scale = 1 / (controller.value.aspectRatio * mediaSize.aspectRatio);
      return Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [


            Stack(
              children: [

                GestureDetector(

                  child:  ClipRect(
                    clipper: _MediaSizeClipper(mediaSize),
                    child: Transform.scale(
                      scale: scale,
                      alignment: Alignment.topCenter,
                      child: CameraPreview(controller),
                    ),
                  ),
                ) ,
                Padding(
                  padding:   EdgeInsets.symmetric(horizontal: 10,vertical:   MediaQuery.of(context).size.height*0.06),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [



                      const SizedBox(),
                      GestureDetector(
                        onTap: () {
                        Navigator.pop(context);
                        },
                        child:  Container(
                          margin:   const EdgeInsets.symmetric(horizontal: 20),

                          height: 35,
                          width: 35,
                          child: const Icon(CupertinoIcons.clear,size: 30,color: Colors.white,),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  GestureDetector(
                    onTap: () {
                      if (LocalData.cameras!.length > 1) {
                        setState(() {
                          selectedCamera = selectedCamera == 0 ? 1 : 0;
                          changeCamera(selectedCamera);
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('No secondary camera found'),
                          duration: Duration(seconds: 2),
                        ));
                      }
                    },
                    child:  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),

                      height: 35,
                      width: 35,
                      child: Image.asset(
                          ImageLinksConstant
                              .switchCamera,
                          fit: BoxFit.cover),
                    ),
                  ),
                Container(
                  margin: const EdgeInsets.only(bottom: 60,),
                  child:   GestureDetector(
                      onTap: () async {
                        await _initializeControllerFuture;
                        await controller.startVideoRecording();
                        setState(() {


                        });
                      },
                      child:CircleAvatar(
                        backgroundColor: Colors.white30
                        ,
                        radius: 45,
                        child:  CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.white,
                          child: SvgPicture.asset(
                              ImageLinksConstant
                                  .recordIcon,
                              fit: BoxFit.fitWidth),
                        ),
                      )
                  ),
                ),
                  GestureDetector(
                    onTap: () {
                      if (capturedImages.isEmpty) return;
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GalleryScreen(
                                  images: capturedImages.reversed.toList())));
                    },
                    child:  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),

                      height: 35,
                      width: 35,
                      child: Image.asset(
                          ImageLinksConstant
                              .galleryIcon,
                          fit: BoxFit.cover),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      );
    }

  }

}

class _MediaSizeClipper extends CustomClipper<Rect> {
  final Size mediaSize;
  const _MediaSizeClipper(this.mediaSize);
  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(0, 0, mediaSize.width, mediaSize.height);
  }
  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) {
    return true;
  }
}
