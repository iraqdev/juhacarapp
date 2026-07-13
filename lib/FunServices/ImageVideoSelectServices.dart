// import 'package:ffmpeg_kit_flutter/ffprobe_kit.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:nanoid/nanoid.dart';
import 'package:video_player/video_player.dart';
import 'dart:typed_data';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
// bool editInfo = false;
Future<MetaDataModel> getImageMetadata(BuildContext context,imagePAth) async {

  MetaDataModel metaDataModel = new MetaDataModel.fromMap({
    "filename": 'elementLMediaImage',
    "mime": 'video/mp4',//'image/jpeg',//
    "filesize": 0,
  });

  File _photo = File(imagePAth);


  // setState(() {
  //   editInfo=true;
  // });
  try{
    String Filename = pathF.basename(_photo.path);

    final FileData = await _photo.readAsBytes();
    final FileUrl = _photo.path;
    final custom_length_id = nanoid(10);

    print(FileUrl);
    print(custom_length_id);

    final headerLen = FileData.length > 32 ? 32 : FileData.length;
    final FileMIME = lookupMimeType(
          Filename,
          headerBytes: headerLen > 0 ? FileData.sublist(0, headerLen) : null,
        ) ??
        lookupMimeType(_photo.path) ??
        'image/jpeg';
    final fileType = FileMIME.contains('/') ? FileMIME.split('/')[0] : 'image';

    myimage.Image? decoded = myimage.decodeImage(FileData);
    if (decoded == null) {
      print('getImageMetadata: decodeImage returned null');
      metaDataModel.checkAspectRatio = 0;
      return metaDataModel;
    }

    // تقليل حجم الصورة قبل base64 لتجنب نفاد الذاكرة وإغلاق التطبيق (OOM) على الصور الكبيرة
    const int maxSide = 1280;
    myimage.Image work = decoded;
    if (work.width > maxSide || work.height > maxSide) {
      if (work.width >= work.height) {
        work = myimage.copyResize(work, width: maxSide, interpolation: myimage.Interpolation.linear);
      } else {
        work = myimage.copyResize(work, height: maxSide, interpolation: myimage.Interpolation.linear);
      }
    }

    final thumb = myimage.copyResize(work, width: 128, height: 128, interpolation: myimage.Interpolation.linear);
    final thumbnailData = myimage.encodeJpg(thumb, quality: 80);
    final thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    final mainJpg = myimage.encodeJpg(work, quality: 82);
    final mainU8 = Uint8List.fromList(mainJpg);

    metaDataModel.mainBase64 = uint8ListTob64(mainU8);
    metaDataModel.thumbnailBase64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);
    metaDataModel.filename = Filename;
    metaDataModel.mime = 'image/jpeg';
    metaDataModel.filesize = mainU8.length;
    metaDataModel.filetypa = fileType;

    metaDataModel.durationMedia = 0;
    metaDataModel.sizeMedia = mainU8.length.toDouble();

    final w = work.width.toDouble();
    final h = work.height.toDouble();
    final aspectRatio = h > 0 ? w / h : 1.0;
    metaDataModel.aspectRatio = aspectRatio;
    metaDataModel.heightMedia = work.height;
    metaDataModel.widthMedia = work.width;
    metaDataModel.checkAspectRatio = aspectRatio < 2.0 ? 1 : 2;
    //1 normal image
    //2 panorama

  }catch(exp){
    print(exp.toString());
    metaDataModel.checkAspectRatio = 0;
  }finally{

    return metaDataModel;
  }




}


// Future<void> getVideoMetadataFFMMGG(String videoPath) async {
//   await FFprobeKit.getMediaInformation(videoPath).then((info) async {
//     final properties = await info.getMediaInformation();
//     if (properties != null) {
//       final size =   properties.getAllProperties();
//       final width = size?['streams'][0]['width']??0;
//       final height = size!['streams'][0]['height']??0;
//       print('Original size: $size');
//       print('Original Width: $width');
//       print('Original Height: $height');
//     } else {
//       print('Failed to retrieve video properties.');
//     }
//   }).catchError((e) {
//     print('Error: $e');
//   });
// }
bool isReelsDimmison(int width, int height) {
  // شرط "ريلز": الفيديو في الوضع العمودي ومدته أقل أو تساوي 60 ثانية
  print('isReelsDimmison');
  print(height);
  print(width);

  return height > width ;
}


Future<MetaDataModel> getVideoMetadata(String pathV) async {
  print('RV');
  int checkVideo=0;
  MetaDataModel metaDataModel = new MetaDataModel.fromMap({
    "filename": 'elementLMediaImage',
    "mime": 'video/mp4',//'image/jpeg',//
    "filesize": 0,
  });
  final videoController = VideoPlayerController.file(File(pathV));

  try {
    // Initialize the video controller
    await videoController.initialize();

    // await getVideoMetadataFFMMGG(pathV);

    // Get metadata
    final videoDuration = videoController.value.duration.inSeconds;
    metaDataModel.durationMedia = videoDuration;
    // final aspectRatio = videoController.value.aspectRatio; //9:16
    // metaDataModel.aspectRatio = aspectRatio;


    metaDataModel.widthMedia = videoController.value.size.width.toInt();
    metaDataModel.heightMedia = videoController.value.size.height.toInt();
    final aspectRatio =(metaDataModel.heightMedia/metaDataModel.widthMedia);
    metaDataModel.aspectRatio = aspectRatio;

    const double reelAspectRatio = 9 / 16; // 0.5625
    const double marginOfError = 0.02; // 2% error margin

    if(videoDuration < 180 ){
      if (isReelsDimmison(metaDataModel.widthMedia ,metaDataModel.heightMedia)){
        print('Assuming it\'s a "reel" type video.');
        checkVideo = 2;
      } else {
        print('Assuming it\'s a regular video.');
        checkVideo = 1;
      }
    }else{
      checkVideo=3;
    }


    //old to check if reels by 9:166
    // if (videoDuration < 60 && (aspectRatio - reelAspectRatio).abs() <= marginOfError) {
    //   print('Assuming it\'s a "reel" type video.');
    //   checkVideo = 2;
    // } else {
    //   print('Assuming it\'s a regular video.');
    //   checkVideo = 1;
    // }
    //

    File _video = File(pathV);
    String Filename = pathF.basename(_video.path);

    var FileMIME = lookupMimeType(Filename); //_photo.absolute;// await controller1.getFileMIME(event);
    var FileSize = await _video.length();
    var FileData = await _video.readAsBytes();
    var FileUrl = _video.path;
    var custom_length_id = nanoid(10);



    // print(FileData);
    print(FileUrl);
    print(custom_length_id);
    var fileType = FileMIME!.split('/')[0];
    // myimage.Image? image = await myimage.decodeImage(FileData);
    // myimage.Image thumbnail = myimage.copyResize( image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
//     List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    // Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);


    metaDataModel.mainBase64 = uint8ListTob64(FileData);

    // metaDataModel.thumbnailBase64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);
    metaDataModel.filename = Filename;
    metaDataModel.mime=FileMIME;

    metaDataModel.filesize=FileSize;
    metaDataModel.filetypa=fileType;



    metaDataModel.durationMedia=0;
    metaDataModel.sizeMedia=FileSize.toDouble();

  } catch (e) {
    print('Error occurred while getting video metadata: $e');
    checkVideo = 0;
  } finally {
    // Dispose of the video controller to release resources
    videoController.dispose();
    metaDataModel.checkAspectRatio = checkVideo;
    return metaDataModel;
  }
}

/*
   AspectRatio(
       aspectRatio: 16 / 9,
       child: ChewieListItem(
       videoPlayerController:
        VideoPlayerController.network(
        links[index],
        ),
        looping: false,
      ),
   ),
 */
// Future<bool> isPanorama(String imagePAth) async {
//   File _photo = File(imagePAth);
//   Uint8List imageData = await _photo.readAsBytes();
//   // Decode the image
//   ui.Codec codec = await ui.instantiateImageCodec(imageData);
//   ui.FrameInfo frameInfo = await codec.getNextFrame();
//
//   // Get image dimensions
//   double aspectRatio = frameInfo.image.width / frameInfo.image.height;
//
//   // Check if it's a panorama (you can adjust the threshold as needed)
//   return aspectRatio >= 2.0;
// }

Future<void> uploadFile() async{
  // MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
  // if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
  //   // if(mounted){}
  //   bool retAvatar =   await mDbBasicInfoFun.setReplaceOnceImageFun(
  //       StoresModel.staticNameCollection(),
  //       storeModel.id.toString(),
  //       // {"urlImageAvatar": Filename},
  //       {'StroeLogoImg':{ "filename": Filename,
  //         "mime": FileMIME,
  //         "filesize": FileSize,
  //       }
  //       },
  //       myUsersApp_Provider.userApp.token.toString(),
  //       'StroeLogoImg',
  //       { "blop": headerB64,
  //         "blopthumbnail": thumbnailDataU8HeaderB64,
  //         "filename": Filename,
  //         "mime": FileMIME,
  //         "filesize": FileSize,
  //       },
  //
  //       context
  //   );
  //
  //   print(retAvatar);
  //   if(retAvatar==true){
  //     storeModel.StroeLogoImg=new MetaDataModel.fromMap({ "filename": Filename,
  //       "mime": FileMIME,
  //       "filesize": FileSize,
  //     });
  //
  //   }
  //   setState(() {
  //     editInfo=false;
  //   });
  // }

}