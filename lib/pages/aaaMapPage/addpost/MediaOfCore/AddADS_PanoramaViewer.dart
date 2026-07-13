import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:panorama_viewer/panorama_viewer.dart';

class AddADS_PanoramaViewer extends StatefulWidget {
  final String PanoramahUrl;
  final File? PanoramahFile;
  final int FilePathOrURLServer;
  final String token;
  const AddADS_PanoramaViewer({
    super.key,
    required this.FilePathOrURLServer,
    required this.PanoramahUrl,
    required this.PanoramahFile,
    required this.token,
  });

  @override
  State<AddADS_PanoramaViewer> createState() => _AddADS_PanoramaViewerState();
}

class _AddADS_PanoramaViewerState extends State<AddADS_PanoramaViewer> {
  final GlobalKey<PanoramaState> _panoKey = GlobalKey();
  final PanoramaController _controller = PanoramaController();
  void zoomIn() {
    final currentState = _panoKey.currentState;
    if (currentState != null) {
      final currentZoom = currentState.scene!.camera.zoom;
      // Correct way to increase zoom
      currentState.scene!.camera.zoom = currentZoom + 0.3;
      setState(
          () {}); // Call setState to rebuild the widget with the new zoom level
    }
  }

  void zoomOut() {
    final currentState = _panoKey.currentState;
    if (currentState != null) {
      final currentZoom = currentState.scene!.camera.zoom;
      // Correct way to decrease zoom
      currentState.scene!.camera.zoom = currentZoom - 0.3;
      setState(
          () {}); // Call setState to rebuild the widget with the new zoom level
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  bool tiktok = true;
  @override
  void initState() {
    super.initState();
    print('reload');
    print(widget.FilePathOrURLServer);
    print(widget.token.toString());

    if (widget.FilePathOrURLServer == 2) {
      print('${firebaseUploadPublicUrl(widget.PanoramahUrl)}');
      //   tiktok=true;
      //   progress = 0.0;
      //   thenreloadWid();
    }
  }

  double progress = 0.0;
  Future<void> thenreloadWid() async {
    // محاكاة تقدم التحميل
    // محاكاة تقدم التحميل بشكل متسلسل
    await Future.delayed(Duration(milliseconds: 100));
    setState(() {
      progress = 0.3;
    });

    await Future.delayed(Duration(milliseconds: 200));
    setState(() {
      progress = 0.6;
    });

    await Future.delayed(Duration(milliseconds: 300));
    setState(() {
      progress = 1.0;
    });

    await Future.delayed(Duration(milliseconds: 300));
    setState(() {
      tiktok = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height,
      // width:  MediaQuery.of(context).size.width,
      child: Stack(
        children: [
          Listener(
            onPointerSignal: (event) {
              if (event is PointerScrollEvent) {
                double yScroll = event.scrollDelta.dy;
                if (yScroll <= 0) {
                  zoomIn();
                }
                if (yScroll > 0) {
                  zoomOut();
                }
              }
            },
            child:
                // tiktok==true?
                // Center(
                //   child: CircularProgressIndicator(
                //     value: progress, // تعيين قيمة التقدم
                //   ),
                // ):
                PanoramaViewer(
              key: _panoKey,
              panoramaController: _controller,
              animSpeed: 0.1,
              child: widget.FilePathOrURLServer == 1
                  ?
                  // Image.file(widget.PanoramahFile!)
                  Image.file(
                      widget.PanoramahFile!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(child: Icon(Icons.error, size: 32));
                      },
                    )
                  : Image.network(
                      '${firebaseUploadPublicUrl(widget.PanoramahUrl)}',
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
                        'x-auth-token': widget.token.toString(),
                      },
                    ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height / 3,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: IconButton.filledTonal(
                      onPressed: zoomIn,
                      icon: const Icon(Icons.zoom_in),
                      // iconSize: 32,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: IconButton.filledTonal(
                      onPressed: zoomOut,
                      icon: const Icon(Icons.zoom_out),
                      // iconSize: 32,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
