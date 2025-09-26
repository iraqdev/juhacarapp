// ignore_for_file: must_be_immutable

import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/app_constants/localData.dart';
import 'package:juhacar/ramiwork/model/reel_video_model.dart';
import 'package:juhacar/ramiwork/screen/reels/camera_reels_screen.dart';
import 'package:juhacar/ramiwork/screen/reels/video_reels_player_screen.dart';
// import 'package:share_plus/share_plus.dart';

class ReelsMainScreen extends StatefulWidget {
  final List<Post> postDetails;
  final int startIndex;

  const ReelsMainScreen(
      {Key? key, required this.postDetails, required this.startIndex})
      : super(key: key);

  @override
  State<ReelsMainScreen> createState() => _ReelsMainScreenState();
}

class _ReelsMainScreenState extends State<ReelsMainScreen> {
  TextStyle textStyle1 = const TextStyle(
    color: Colors.white,
    fontSize: 15,
  );
  bool likeBtnSwitch = false, dislikeBtnSwitch = false, subscribeSwitch = false;
  String subscribeText = 'Subscribe';

  void showAlertDialog(BuildContext context, int index) {
    Widget cancelButton = TextButton(
      child: const Text(
        'Cancel',
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text(
        'Unsubscribe',
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
        ),
      ),
      onPressed: () {
        setState(() {
          subscribeText = 'Subscribe';

          subscribeSwitch = false;
        });
        Navigator.of(context).pop();
      },
    );

    AlertDialog alert = AlertDialog(
      content: Text(
        'Unsubscribe from\n@${widget.postDetails[index].creator.handle}?',
        style: const TextStyle(fontSize: 19),
      ),
      actions: [
        cancelButton,
        continueButton,
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  bool isPauseVideo = false;
  @override
  void deactivate() {
    // TODO: implement deactivate
    super.deactivate();
    isPauseVideo = true;
  }

  @override
  Widget build(BuildContext context) {
    return (widget.postDetails.isNotEmpty)
        ? Scaffold(
            body: PageView.builder(
              //to make the whole page scrollable
              itemCount: 10,
              controller: PageController(
                  initialPage: widget.startIndex, viewportFraction: 1),
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                return Stack(
                  //to put all other elements on top of the video
                  children: [
                    (isPauseVideo)
                        ? const SizedBox()
                        : ShortsPlayer(
                            shortsUrl: (index == 2)
                                ? "https://v3.cdnpk.net/videvo_files/video/premium/partners0144/large_watermarked/BB_c7f27524-47c2-44e7-81c8-af30048a82c2_FPpreview.mp4"
                                : widget.postDetails[index].submission.mediaUrl,
                          ),

                    //all stacked options
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          //upper options row

                          Container(
                            margin: const EdgeInsets.only(
                                top: 40, left: 10, right: 10),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // back-arrow + shorts-heading row
                                GestureDetector(
                                  onTap: () async {
                                    LocalData.cameras =
                                        await availableCameras();

                                    Future.delayed(
                                        const Duration(milliseconds: 200), () {
                                      //your code goes here
                                      setState(() {
                                        isPauseVideo = true;
                                      });
                                    }).then((value) => {
                                          if (mounted)
                                            {
                                              Navigator.of(context)
                                                  .push(MaterialPageRoute(
                                                    builder: (context) =>
                                                        const CameraReelsScreen(),
                                                  ))
                                                  .then((value) => {
                                                        setState(() {
                                                          isPauseVideo = false;
                                                        })
                                                      })
                                            }
                                        });
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        icon: const Icon(
                                          CupertinoIcons.arrow_right,
                                          color: Colors.white,
                                          size: 32,
                                        ),
                                      ),
                                      Container(
                                        alignment: Alignment.center,
                                        width: 127,
                                        height: 32,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(50),
                                            color:
                                                Colors.black.withOpacity(0.4)),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              margin: const EdgeInsets.all(5),
                                              height: 20,
                                              width: 20,
                                              child: SvgPicture.asset(
                                                  ImageLinksConstant
                                                      .addVideoIcon,
                                                  fit: BoxFit.fitWidth),
                                            ),
                                            const Text(
                                              'انشاء مقطع',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                                //search + camera + menu row
                                IconButton(
                                  onPressed: () {},
                                  icon: CircleAvatar(
                                    backgroundColor: Colors.black,
                                    backgroundImage: NetworkImage(
                                        widget.postDetails[index].creator.pic),
                                    radius: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          //lower-operations row
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 40, horizontal: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                //video content details
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // userprofile details
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.black,
                                          backgroundImage: NetworkImage(widget
                                              .postDetails[index].creator.pic),
                                          radius: 20,
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 10),
                                          child: Text(
                                            'محمد همام',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            if (subscribeSwitch) {
                                              // showAlertDialog(context, index);
                                            } else {
                                              setState(() {
                                                subscribeText = 'Subscribed';

                                                subscribeSwitch = true;
                                              });
                                            }
                                          },
                                          child: Container(
                                            width: 67,
                                            height: 28,
                                            alignment: Alignment.center,
                                            margin:
                                                const EdgeInsets.only(left: 8),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: Colors.white,
                                                  width: 1),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: const Text(
                                              "متابعة",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Text(
                                        "سيارة للبيع",
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                //like + dislike + comments + share options
                                SizedBox(
                                  child: Column(
                                    children: [
                                      //like btn
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              if (likeBtnSwitch) {
                                                likeBtnSwitch = false;
                                                widget.postDetails[index]
                                                    .reaction.count--;
                                                Colors.white;
                                              } else {
                                                likeBtnSwitch = true;
                                                widget.postDetails[index]
                                                    .reaction.count++;
                                                Colors.blue;
                                                if (dislikeBtnSwitch) {
                                                  Colors.white;
                                                }
                                              }
                                            });
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 28,
                                                width: 28,
                                                child: SvgPicture.asset(
                                                    ImageLinksConstant.likeIcon,
                                                    fit: BoxFit.fitWidth),
                                              ),
                                              Text(
                                                widget.postDetails[index]
                                                    .reaction.count
                                                    .toString(),
                                                style: textStyle1,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      //comment btn
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 10),
                                        child: InkWell(
                                          // onTap: (){
                                          //   setState(() {
                                          //     //open modal box
                                          //   });
                                          // },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 25,
                                                width: 25,
                                                child: SvgPicture.asset(
                                                    ImageLinksConstant
                                                        .commentsIcon,
                                                    fit: BoxFit.fitWidth),
                                              ),
                                              Text(
                                                widget.postDetails[index]
                                                    .comment.count
                                                    .toString(),
                                                style: textStyle1,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // share btn
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 10),
                                        child: InkWell(
                                          onTap: () {
                                            // Share.share(widget
                                            //     .postDetails[index]
                                            //     .submission
                                            //     .mediaUrl);
                                          },
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: Image.asset(
                                                    ImageLinksConstant
                                                        .shearIcon,
                                                    fit: BoxFit.cover),
                                              ),
                                              Text(
                                                '20',
                                                style: textStyle1,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // share btn
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 10),
                                        child: InkWell(
                                          onTap: () {},
                                          child: const Icon(
                                            Icons.more_vert,
                                            color: Colors.white,
                                            size: 26,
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
                      ),
                    )
                  ],
                );
              },
            ),
          )
        : const Center(
            child: CircularProgressIndicator(),
          );
  }
}

class SpinKitSpinningLines {}
