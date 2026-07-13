// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:juhacar/constants/global_variables.dart';
// import 'package:video_player/video_player.dart';
// // At the top level of your file, outside any class
// final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
// class ReelsGeneralJuhaPlayer extends StatefulWidget {
//   final String videoUrl;
//   final File? videoFile;
//   final int FilePathOrURLServer;
//   final String viewerType; //نوع العرض فديو ام ريلز
//   final int initStatus; //حالة التشغيل الاولية مشغلة ام متوقف
//   final String token;
//   const ReelsGeneralJuhaPlayer(
//       {Key? key,
//       required this.videoUrl,
//       required this.viewerType,
//       required this.initStatus,
//       required this.FilePathOrURLServer,
//       this.videoFile, required this.token})
//       : super(key: key);
//
//   @override
//   State<ReelsGeneralJuhaPlayer> createState() => _ReelsGeneralJuhaPlayerState();
// }
//
// class _ReelsGeneralJuhaPlayerState extends State<ReelsGeneralJuhaPlayer> with RouteAware {
//   // ... (rest of your code)
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
//
//   }
//
//   // void _handleRouteChange() {
//   //   routeObserver.didPush(route, previousRoute)
//   //   if (!ModalRoute.of(context)!.isCurrent) {
//   //     // The route is no longer the current route, so the widget is being removed
//   //     videoPlayerController.pause(); // Pause the video
//   //     ModalRoute.of(context)?.removeListener(_handleRouteChange); // Remove the listener
//   //   }
//   // }
//
//   @override
//   void didPushNext() {
//     // Called when the top route has been popped off, and the current route shows up.
//     videoPlayerController.pause(); // Pause the video
//     setState(() {
//       tapCount=1;
//       playIconVisible = false;
//     });
//     /*
//      setState(() {
//                 tapCount++;
//               });
//               if (tapCount % 2 == 0) {
//                 videoPlayerController.play();
//                 setState(() {
//                   playIconVisible = true;
//                 });
//               } else {
//                 videoPlayerController.pause();
//                 setState(() {
//                   playIconVisible = false;
//                 });
//               }
//      */
//   }
//
//
//   late VideoPlayerController videoPlayerController;
//   late Future<void> _initializeVideoPlayerFuture;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     print('widget.videoUrl');
//     print(widget.videoUrl);
//
//     if (widget.FilePathOrURLServer == 1) {
//       videoPlayerController = VideoPlayerController.file(widget.videoFile!);
//       _initializeVideoPlayerFuture =
//           videoPlayerController.initialize().then((value) {
//         widget.initStatus == 0
//             ? videoPlayerController.play()
//             : videoPlayerController.pause();
//         widget.initStatus == 0 ? tapCount = 0 : tapCount = 1;
//         videoPlayerController.setVolume(1);
//         videoPlayerController.setLooping(true);
//         setState(() {});
//       });
//     }
//     else {
//       videoPlayerController =
//           VideoPlayerController.networkUrl(Uri.parse('${firebaseUploadPublicUrl(widget.videoUrl)}'),
//             httpHeaders: {
//               'Content-Type': 'application/json; charset=UTF-8',
//               'x-auth-token': widget.token.toString(),
//             },
//           );
//       _initializeVideoPlayerFuture =
//           videoPlayerController.initialize().then((value) {
//         // ..initialize().then((value){
//         widget.initStatus == 0
//             ? videoPlayerController.play()
//             : videoPlayerController.pause();
//         widget.initStatus == 0 ? tapCount = 0 : tapCount = 1;
//         videoPlayerController.setVolume(1);
//         videoPlayerController.setLooping(true);
//         setState(() {});
//       });
//     }
//     // Add a listener to detect when the widget is removed from the tree
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   if (mounted) { // Check if the widget is still mounted
//     //     ModalRoute.of(context)?.addListener(_handleRouteChange);
//     //   }
//     // });
//   }
//   // void _handleRouteChange() {
//   //   if (!ModalRoute.of(context)!.isCurrent) {
//   //     // The route is no longer the current route, so the widget is being removed
//   //     videoPlayerController.pause(); // Pause the video
//   //     ModalRoute.of(context)?.removeListener(_handleRouteChange); // Remove the listener
//   //   }
//   // }
//   @override
//   void dispose() {
//     print('dispose reels');
//     // ... (your existing dispose logic)
//
//     // Remove the listener in dispose as well, in case the widget is disposed before being removed from the tree
//     // ModalRoute.of(context)?.removeListener(_handleRouteChange);
//     // Ensure disposing of the VideoPlayerController to free up resources.
//     routeObserver.unsubscribe(this);
//     videoPlayerController.dispose();
//
//
//     super.dispose();
//   }
//
//   int tapCount = 0;
//   bool playIconVisible = true;
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     // print(size.height);
//     // print(size.width);
//
//     return
//       LayoutBuilder(
//         builder: (BuildContext context, BoxConstraints constraints) {
//           double height = constraints.maxHeight;
//           // print("The height of the container is $height");
//           return  GestureDetector(
//             onTap: () {
//               setState(() {
//                 tapCount++;
//               });
//               if (tapCount % 2 == 0) {
//                 videoPlayerController.play();
//                 setState(() {
//                   playIconVisible = true;
//                 });
//               } else {
//                 videoPlayerController.pause();
//                 setState(() {
//                   playIconVisible = false;
//                 });
//               }
//             },
//             child:
//             Container(
//               color: Colors.black,
//               // Use a FutureBuilder to display a loading spinner while waiting for the
//               // VideoPlayerController to finish initializing.
//               child: Stack(
//                 alignment: Alignment.topRight,
//                 children: [
//                   FutureBuilder(
//                     future: _initializeVideoPlayerFuture,
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.done) {
//                         // late bool isPortrait;
//
//                         return
//                           // widget.viewerType == 'Video'?
//                           //  (videoPlayerController.value.size.height>size.height)?
//                           //   (videoPlayerController.value.size.width> videoPlayerController.value.size.height) &&
//                           (videoPlayerController.value.size.width> videoPlayerController.value.size.height) && (constraints.maxHeight>size.width) ?
//                           Center(
//                             child: AspectRatio(
//                               aspectRatio: videoPlayerController.value.aspectRatio,
//                               child: VideoPlayer(videoPlayerController),
//                             ),
//                           )
//                               : SizedBox.expand(
//                             child: AspectRatio(
//                               aspectRatio:  videoPlayerController.value.aspectRatio,
//                               // videoPlayerController.value.size.height,
//                               child: VideoPlayer(videoPlayerController),
//                             ),
//                           );
//                       } else {
//                         // If the VideoPlayerController is still initializing, show a
//                         // loading spinner.
//                         return const Center(
//                           child: CircularProgressIndicator(),
//                         );
//                       }
//                     },
//                   ),
//                   // //SmoothVideoProgress
//                   // Positioned(bottom: 0
//                   //   ,child:
//                   //   Container(
//                   //     width:MediaQuery.of(context).size.width,
//                   //     height: 3,
//                   //     margin: const EdgeInsets.only(bottom: 15),
//                   //     child:
//                   //     SmoothVideoProgress(
//                   //         controller: videoPlayerController,
//                   //         builder: (context, position, duration, child) {
//                   //
//                   //           return ( duration.inMilliseconds.toDouble()==0.0)?
//                   //           LinearProgressIndicator(
//                   //             color: Colors.red,
//                   //             backgroundColor: Colors.redAccent.withOpacity(0.4),
//                   //           ):ProgressBar(
//                   //             current: (position.inMilliseconds.isNaN)?  0:position.inMilliseconds.toDouble() ,
//                   //
//                   //
//                   //             max: duration.inMilliseconds.toDouble(),
//                   //           );
//                   //         }
//                   //     ),),
//                   // ),
//
//
//                   // //playIconVisible
//                   // Positioned(
//                   //   bottom: 20,
//                   //   left: MediaQuery.of(context).size.width/2,
//                   //   child: Padding(
//                   //
//                   //       padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
//                   //       child: (!playIconVisible)
//                   //           ? const Icon(Icons.play_circle_outline_rounded,color: Colors.white,)
//                   //           : const Icon(Icons.pause_circle_outline_outlined,color: Colors.white,)
//                   //   ),
//                   // ),
//                 ],
//               ),
//               // floatingActionButton: FloatingActionButton(
//               //   onPressed: () {
//               //     // Wrap the play or pause in a call to `setState`. This ensures the
//               //     // correct icon is shown.
//               //     setState(() {
//               //       // If the video is playing, pause it.
//               //       if (videoPlayerController.value.isPlaying) {
//               //         videoPlayerController.pause();
//               //       } else {
//               //         // If the video is paused, play it.
//               //         videoPlayerController.play();
//               //       }
//               //     });
//               //   },
//               //   // Display the correct icon depending on the state of the player.
//               //   child: Icon(
//               //     videoPlayerController.value.isPlaying ? Icons.pause : Icons.play_arrow,
//               //   ),
//               // ),
//             ),
//           );;
//         },
//       );
//
//   }
// }
