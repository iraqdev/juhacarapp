import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

class StoreCardInfoForASKWid extends StatelessWidget {
  final StoresModel storesModel;
  const StoreCardInfoForASKWid({Key? key, required this.storesModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final logoFilename =
        storesModel.StroeLogoImg?.filename?.toString().trim() ?? '';
    final logoUrl = logoFilename.isEmpty
        ? ''
        : firebaseUploadThumbnailPublicUrl(logoFilename);
    return Column(
      children: [
        // Container(
        //   margin: const EdgeInsets.only(left: 15,right: 15,top: 10),
        //   alignment: Alignment.centerRight,
        //   child: Text(
        //     "صاحب الاعلان",
        //     textDirection: TextDirection.rtl,
        //     style: TextStyle(
        //         height: 1.0,
        //         color: ColorsConstant.eerieBlack,
        //         fontSize: 20,
        //         fontWeight: FontWeight.w500),
        //   ),
        // ),
        Container(
          height: 108,
          width: double.infinity,
          margin: const EdgeInsets.all(15),
          decoration: BoxDecoration(
              color: ColorsConstant.whiteWithGray,
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        storesModel.TitleStore.toString(),
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                            height: 1.0,
                            color: ColorsConstant.eerieBlack,
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    backgroundImage:
                        logoUrl.isNotEmpty ? NetworkImage(logoUrl) : null,
                    radius: 40,
                    child: logoUrl.isEmpty
                        ? const Icon(Icons.error, size: 32)
                        : null,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              ),

              // Container(
              //
              //   height: 44,
              //   margin: const EdgeInsets.all(5),
              //   decoration: BoxDecoration(
              //     color: ColorsConstant.blue,
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     children: [
              //       const Text(
              //         "متابعة",
              //         style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             color: Colors.white,
              //             fontSize: 20),
              //       ),
              //       Padding(
              //         padding: const EdgeInsets.all(4),
              //         child: SvgPicture.asset(
              //           ImageLinksConstant.userAddIcon,
              //           fit: BoxFit.fitHeight,
              //           height: 24,
              //           width: 24,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        )
      ],
    );
  }
}
