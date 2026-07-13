import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/pages/aaaMapPage/ProfileStoreOrUserDir/MainProfileStoreOrUser.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

class AdsOwner extends StatelessWidget {
  final CoreMainModel coreMainModel;
  final double parentHeight;
  final double parentWidth;
  const AdsOwner(
      {Key? key,
      required this.coreMainModel,
      required this.parentHeight,
      required this.parentWidth})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    MyUsersApp_Provider myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    String token = '';
    token = myUsersApp_Provider.userApp.token.toString();
    String URlAvataOwner = '';
    String NameOwner = '';
    String OwnerIdUser = coreMainModel.UserId.toString().trim();
    String OwnerIdStore = coreMainModel.StoreId.toString().trim();
    String goToStoreOrUser = '';
    if (coreMainModel.UserId.toString().trim() ==
        coreMainModel.StoreId.toString().trim()) {
      URlAvataOwner = coreMainModel.UserImg!.filename.toString();
      NameOwner = coreMainModel.UserName.toString();
      goToStoreOrUser = 'user';
    } else {
      URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
      NameOwner = coreMainModel.StoreName.toString();
      goToStoreOrUser = 'store';
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        //contact and title
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Padding(
            //   padding: const EdgeInsets.only(left: 8.0,bottom: 8),
            //   child: ContactWid(parentWidth:parentWidth,coreMainModel: coreMainModel,),
            // ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8),
              child: Container(
                // margin: const EdgeInsets.only(left: 15,right: 15,top: 10),
                alignment: Alignment.centerRight,
                child: Text(
                  "صاحب الاعلان",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                      height: 1.0,
                      color: ColorsConstant.eerieBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            /*
                URlAvataOwner = coreMainModel.StoreImgLogo!.filename.toString();
      NameOwner     = coreMainModel.StoreName.toString();
      goToStoreOrUser='store';
      OwnerId
             */
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => JuhaProfilePage(
                        StoreIdOut: OwnerIdStore,
                        UserIdOut: OwnerIdUser,
                        typeObjectComT: goToStoreOrUser,
                      )), // Replace YourNextPage with the page you want to navigate to
            );
          },
          child: Container(
            height: 108,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 15),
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
                          NameOwner.toString(),
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              height: 1.0,
                              color: ColorsConstant.eerieBlack,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   crossAxisAlignment: CrossAxisAlignment.center
                        //   ,children: [
                        //   Text(
                        //     "(41)",
                        //     textDirection: TextDirection.rtl,
                        //     style: TextStyle(
                        //
                        //         color: ColorsConstant.eerieBlack,
                        //         fontSize: 18,
                        //         fontWeight: FontWeight.bold),
                        //   ),
                        //   const SizedBox(width: 5,),
                        //   RatingBar.builder(
                        //     initialRating: 3.4,
                        //     minRating: 1,
                        //     direction: Axis.horizontal,
                        //     allowHalfRating: true,
                        //     itemCount: 5,
                        //     itemSize: 24,
                        //     itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
                        //
                        //
                        //     unratedColor: ColorsConstant.appOpacityOrange,
                        //     ignoreGestures: true,
                        //     itemBuilder: (context, _) => SvgPicture.asset(ImageLinksConstant.starIcon
                        //
                        //     ),
                        //     onRatingUpdate: (rating) {
                        //
                        //     },
                        //   ),
                        // ],),

                        // Text(
                        //   NameOwner.toString(),
                        //   textDirection: TextDirection.rtl,
                        //   style: TextStyle(
                        //       height: 1.0,
                        //       letterSpacing: 1.2,
                        //       color: ColorsConstant.graniteGray,
                        //       fontSize: 14,
                        //       fontWeight: FontWeight.bold),
                        // ),
                      ],
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    CircleAvatar(
                      backgroundColor: Colors.grey,
                      radius: 40,
                      backgroundImage: URlAvataOwner.isNotEmpty
                          ? Image.network(
                              //userApp.urlImageAvatar!['filename'].toString()
                              // '${firebaseUploadPublicUrl("thumbnail"+cart.userApp.urlImageAvatar!['filename'].toString())}',
                              '${firebaseUploadPublicUrl(URlAvataOwner.toString())}',
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) {
                                  return child;
                                }
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                              fit: BoxFit.fitHeight,
                              errorBuilder: (context, exception, stackTrack) =>
                                  Icon(
                                Icons.error,
                                size: 32,
                              ),
                              height: 32,
                              width: 32,
                              // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                              headers: {
                                'Content-Type':
                                    'application/json; charset=UTF-8',
                                'x-auth-token': token.toString(),
                              },
                            ).image
                          : Image.asset("assets/icons/gallery.png").image,
                      child: URlAvataOwner.isEmpty
                          ? Icon(Icons.error,
                              size:
                                  32) // Display an icon when image URL is empty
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
          ),
        )
      ],
    );
  }
}
