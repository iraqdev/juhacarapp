import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/addpost/MediaOfCore/ListViewMedia.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class MediaGroupWidget extends StatelessWidget {
  final CoreMainModel coreMainModelFromData;
  final Future<void> Function(CoreMediaTable) onClear;
  final Future<void> Function(BuildContext, String, String, String) MypickImage;
  final Future<String?> Function(BuildContext) showImageSourceDialog;

  const MediaGroupWidget({
    Key? key,
    required this.coreMainModelFromData,
    required this.onClear,
    required this.MypickImage,
    required this.showImageSourceDialog,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListViewMedia(
          coreMainModelFormData: coreMainModelFromData,
          onClear: (CoreMediaTable coreMediaTable) async {
            await onClear(coreMediaTable);
          },
        ),
        Row(
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
          InkWell(
          onTap: () async {
            if (coreMainModelFromData.ListMedia!
                .where((element) => element.ViewerType == 'Video')
                .toList()
                .isEmpty) {
              String? source = await showImageSourceDialog(context);
              if (source != null) {
                await MypickImage(context, 'Video', 'Video', source);
              }
            }
          },
          child: AddVideoButtons(
              lengthType: coreMainModelFromData.ListMedia!
                  .where((element) => element.ViewerType == 'Video')
                  .toList()
                  .length),
        ),
          InkWell(
            onTap: () async {
              if (coreMainModelFromData.ListMedia!
                  .where((element) => element.ViewerType == 'Image')
                  .toList()
                  .length <
                  5) {
                String? source = await showImageSourceDialog(context);
                if (source != null) {
                  await MypickImage(context, 'Image', 'Image', source);
                }
              }
            },
            child: AddImageButtons(
                lengthType: coreMainModelFromData.ListMedia!
                    .where((element) => element.ViewerType == 'Image')
                    .toList()
                    .length),
          ),
        ],)

      ],
    );
  }
}

class AddVideoButtons extends StatelessWidget {
  final int lengthType;
  const AddVideoButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Container(
          width:( MediaQuery.of(context).size.width-40)/2,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.00, -1.00),
              end: Alignment(0, 1),
              colors: [
                Color(0xFFCA60F1),
                Color(0xFF9930BE),
              ],
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child:
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                ' ${lengthType}  فديو للسؤال ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                // clipBehavior: Clip.antiAlias,
                // decoration: BoxDecoration(),
                child: SvgPicture.asset(ImageLinksConstant.videoRecIcon,fit: BoxFit.cover,),//addVideo2Icon

              ),
            ],
          ),
        ),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.end,
        //   children: [
        //     Padding(
        //       padding: const EdgeInsets.only(top: 8.0),
        //       child: Text('فديو للمشكة'),
        //     ),
        //   ],
        // ),
      ],);
  }
}


class AddImageButtons extends StatelessWidget {
  final int lengthType;
  const AddImageButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
          width:( MediaQuery.of(context).size.width-40)/2,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
              borderRadius: BorderRadius.circular(8),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 12,
                offset: Offset(-3, 4),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 22,
                offset: Offset(-14, 17),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 30,
                offset: Offset(-31, 38),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 35,
                offset: Offset(-56, 68),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 39,
                offset: Offset(-87, 107),
                spreadRadius: 0,
              )
            ],
          ),
          child:   Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${lengthType} صور للسؤال ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                // clipBehavior: Clip.antiAlias,
                // decoration: BoxDecoration(),
                child: SvgPicture.asset(ImageLinksConstant.addImageslist,color: Colors.green, fit: BoxFit.cover,),

              ),
            ],
          ),

        ),

        // Row(
        //   mainAxisAlignment: MainAxisAlignment.end,
        //   children: [
        //     Padding(
        //       padding: const EdgeInsets.only(top: 8.0),
        //       child: Text('صور للمشكلة'),
        //     ),
        //   ],
        // ),
      ],);
  }
}
