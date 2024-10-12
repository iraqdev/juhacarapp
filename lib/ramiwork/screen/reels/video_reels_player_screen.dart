import 'package:flutter/material.dart';
import 'package:juhacar/pages/aaaMapPage/HomeScreen/home_widget/slider_ads_widget.dart';
import 'package:smooth_video_progress/smooth_video_progress.dart';
import 'package:video_player/video_player.dart';


class ShortsPlayer extends StatefulWidget {
  final String shortsUrl;

  const ShortsPlayer({Key? key, required this.shortsUrl}) : super(key: key);

  @override
  State<ShortsPlayer> createState() => _ShortsPlayerState();
}

class _ShortsPlayerState extends State<ShortsPlayer> {
  late VideoPlayerController videoPlayerController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    videoPlayerController = VideoPlayerController.network(widget.shortsUrl)
      ..initialize().then((value) {
        videoPlayerController.play();
        videoPlayerController.setVolume(1);
        videoPlayerController.setLooping(true);
        setState(() {});
      });


  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    videoPlayerController.dispose();
  }

  int tapCount = 0;
  bool playIconVisible = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    print(videoPlayerController.value.size.height);
    return GestureDetector(
      onTap: () {
        setState(() {
          tapCount++;
        });
        if (tapCount % 2 == 0) {
          videoPlayerController.play();
          setState(() {
            playIconVisible = true;
          });
        } else {
          videoPlayerController.pause();
          setState(() {
            playIconVisible = false;
          });
        }
      },
      child: Container(
        color: Colors.black,
        child: Stack(alignment: Alignment.topRight, children: [


          (videoPlayerController.value.size.height<size.height)?
          Center(child:
          AspectRatio(
            aspectRatio: videoPlayerController.value.aspectRatio,
            child: VideoPlayer(videoPlayerController),
          ),)
              :
          SizedBox.expand(
            child: AspectRatio(
              aspectRatio: videoPlayerController.value.aspectRatio,
              child: VideoPlayer(videoPlayerController),
            ),
          ),
         Positioned(bottom: 0,child:  Container(
         width:MediaQuery.of(context).size.width
         ,height: 3,
           margin: const EdgeInsets.only(bottom: 15),
           child:SmoothVideoProgress(


             controller: videoPlayerController,
             builder: (context, position, duration, child) {

               return ( duration.inMilliseconds.toDouble()==0.0)?LinearProgressIndicator(
                 color: Colors.red,
                 backgroundColor: Colors.redAccent.withOpacity(0.4),
               ):ProgressBar(
               current: (position.inMilliseconds.isNaN)?  0:position.inMilliseconds.toDouble() ,


               max: duration.inMilliseconds.toDouble(),
               );
             }
           ),),)

          // Padding(
          //   padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 10),
          //   child: (playIconVisible)
          //       ? const Icon(Icons.play_circle_outline_rounded)
          //       : const Icon(Icons.pause_circle_outline_outlined),
          // ),
         
        ]),
      ),
    );
  }
}
