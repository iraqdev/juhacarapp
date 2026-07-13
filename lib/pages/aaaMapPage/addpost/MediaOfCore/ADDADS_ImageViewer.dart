import 'dart:io';

import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:widget_zoom/widget_zoom.dart';
class ADDADS_ImageViewer extends StatelessWidget {
  final String ImageUrl;
  final File? ImageFile;
  final int FilePathOrURLServer;
  final int index;
  final String token;
  const ADDADS_ImageViewer({
    super.key,  required this.FilePathOrURLServer, required this.ImageUrl, required this.ImageFile, required this.index, required this.token,
  });

  @override
  Widget build(BuildContext context) {
    return WidgetZoom(
      heroAnimationTag: 'tag'+ index.toString(),
      zoomWidget:  FilePathOrURLServer==1?
      Image.file(ImageFile!)
          :
      Image.network(


          '${firebaseUploadPublicUrl(ImageUrl.toString())}',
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
      height:(MediaQuery.of(context).size.height *0.55)/2.2,
      width: double.infinity,
      // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token.toString(),
      },
      ),
    );
  }
}
