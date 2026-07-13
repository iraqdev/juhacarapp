import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/AddASKFunServicesG.dart';
import 'package:juhacar/FunServices/ArabicDateView.dart';
import 'package:juhacar/FunServices/checkOwner.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/pages/SkipSpace/GotoForLogintoGeustUser.dart';
import 'package:juhacar/pages/aaaMapPage/Add_Ask_juha/DetailsAskItemPageDir/DetailsAskItemPage.dart';
import 'package:juhacar/pages/aaaMapPage/ZStatistcs/PopupMenuGeneral.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/pages/aaaMapPage/view_mode/view_mode_post/widget/buttomTwoOptinButtonTOmessage.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/LoadingProvider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';

import 'ExpandableText.dart';
import 'MediaCarousel.dart';
import 'lastReplayMessage.dart';

class QuestionCard extends StatelessWidget {
  final String role;
  final String idUSer;
  final String IsStore;
  final CoreMainModel coreMainModel;
  final int index;
  final VoidCallback onRemove;
  final GSpecialLocalDataProvider gSpecialLocalDataProvider;
  final String imagePath;
  final String token;
  final String titleValueProperty;
  final String titleDepartment;
  final String titleCategory;
  final Key? key;
  final UserApp userAppMain;
  QuestionCard({
    required this.role,
    required this.idUSer,
    required this.coreMainModel,
    required this.index,
    required this.onRemove,
    required this.gSpecialLocalDataProvider,
    required this.imagePath,
    required this.userAppMain,
    required this.token,
    required this.titleValueProperty,
    required this.titleDepartment,
    required this.titleCategory,
    required this.IsStore,
    this.key, // Adding the key parameter
  }) : super(key: key); //

  void _handleReplyPress(BuildContext context) async {
    final loadingProvider =
        Provider.of<LoadingProvider>(context, listen: false);

    loadingProvider.setLoading(index, true);

    await ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());

    loadingProvider.setLoading(index, false);
  }

  void _handleWhatsAppTap(BuildContext context, CoreMainModel coreMainModel) {
    if (coreMainModel.AddEditMode == 2) {
      String title = coreMainModel.Title.toString();
      String description = coreMainModel.Title.toString();
      String mediaUrl = coreMainModel.ListMedia!
          .firstWhere((element) => element.ViewerType == 'Image',
              orElse: () =>
                  CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID()))
          .MediaPath!
          .filename
          .toString();
      const typeMedia = "image";
      String phoneNumber = coreMainModel.Phone_Contact.toString();
      // Check if phoneNumber is not empty or null
      if (phoneNumber.isEmpty || phoneNumber == "null") {
        // If there's no phone number, show a notification (for example, using a SnackBar)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('You don\'t have a number')));
      } else {
        // If phoneNumber exists, proceed to send the WhatsApp message
        sendWhatsAppMessage(
            phoneNumber, title, description, mediaUrl, typeMedia);
      }
    }
  }

  // Helper function to extract the car logo URL via the Provider
  String? _findCarLogoUrlViaProvider(
    CoreMainModel? model,
    GSpecialLocalDataProvider? dataProvider,
  ) {
    if (model?.ListAttributes == null ||
        model!.ListAttributes!.isEmpty ||
        dataProvider == null) {
      // print("Debug: Missing coreModel.ListAttributes or dataProvider.");
      return null;
    }

    try {
      // 1. Find the 'MakeBrand' attribute in the coreModel
      final makeBrandAttribute = model.ListAttributes!.firstWhere(
        (attr) => attr.AProperty == 'MakeBrand',
        orElse: () =>
            CoreDetailesModel.fromMap(CoreDetailesModel.staticToJsonID()),
      );

      if (makeBrandAttribute.AValueId == null ||
          makeBrandAttribute.AValueId!.isEmpty) {
        // print("Debug: 'MakeBrand' attribute or its AValueId not found in coreModel.");
        return null; // MakeBrand attribute or its ID is missing
      }

      final String makeBrandValueId = makeBrandAttribute.AValueId!;
      // print("Debug: Found MakeBrand AValueId: $makeBrandValueId");

      // 2. Search the provider's global list for the matching ID
      if (dataProvider.lAValuePropertyForAllAppModel.isEmpty) {
        // print("Debug: Provider's lAValuePropertyForAllAppModel list is empty.");
        return null;
      }

      AValuePropertyForAllAppModel? globalValueItem =
          dataProvider.lAValuePropertyForAllAppModel.firstWhere(
        (globalItem) => globalItem.id == makeBrandValueId,
        orElse: () {
          // print("Debug: No item found in provider list with ID: $makeBrandValueId");
          return AValuePropertyForAllAppModel.fromMap(
              AValuePropertyForAllAppModel
                  .staticToJsonID()); // Explicitly return null if not found
        },
      );

      // if (globalValueItem == null) {
      //   return null; // No matching item found in the provider's list
      // }

      // 3. Extract filename from the found global item's AValueLogo
      if (globalValueItem.AValueLogo != null &&
          globalValueItem.AValueLogo is Map) {
        // AValueLogo is Map<dynamic, dynamic>? - Safely access 'filename'
        final logoFilename =
            globalValueItem.AValueLogo!['filename']?.toString();

        if (logoFilename != null && logoFilename.isNotEmpty) {
          // 4. Construct the full URL
          // print("Debug: Found logo filename: $logoFilename");
          return firebaseUploadPublicUrl(logoFilename);
        } else {
          // print("Debug: Filename key missing or empty in AValueLogo map for ID: $makeBrandValueId");
        }
      } else {
        // print("Debug: AValueLogo is null or not a Map for ID: $makeBrandValueId");
      }
    } catch (e, stackTrace) {
      print("Error looking up car logo via provider: $e\n$stackTrace");
    }

    // Return null if any step failed or on error
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ConvMessageModel convMessageModel = gSpecialLocalDataProvider
        .listLocalConvMessageModel
        .firstWhere((test) => test.CoreId.toString() == coreMainModel.id,
            orElse: () =>
                ConvMessageModel.fromMap(ConvMessageModel.staticToJsonID()));
    print('convMessageModel.msg_Content');
    print(convMessageModel.msg_Content.toString());
    print(convMessageModel.id.toString());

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
    final loadingProvider = Provider.of<LoadingProvider>(context);
    final isLoading = loadingProvider.isLoading(index);
    final replyText = coreMainModel.ActionBOMessage.toString().trim();
    final hasWorkshopReply = replyText.isNotEmpty &&
        coreMainModel.Close_From_How.toString().trim() == 'answered_by_workshop';
    final String? carLogoUrl =
        _findCarLogoUrlViaProvider(coreMainModel, gSpecialLocalDataProvider);
    print('carLogoUrl');
    print(carLogoUrl);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Card(
          color: Color(
              0xF4F2F2FF), //background: #D9D9D9;//Color(0xFFF7F7F7),//Color(0xFFD9D9D9),

          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: EdgeInsets.symmetric(vertical: 10),
          elevation: 0.5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 5),
                  // elevation: 0.5,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.grey,
                              radius: 22,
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
                                            value: loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                : null,
                                          ),
                                        );
                                      },
                                      fit: BoxFit.fitHeight,
                                      errorBuilder:
                                          (context, exception, stackTrack) =>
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
                                  : Image.asset("assets/icons/gallery.png")
                                      .image,
                              child: URlAvataOwner.isEmpty
                                  ? Icon(Icons.error,
                                      size:
                                          32) // Display an icon when image URL is empty
                                  : null,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 2.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      NameOwner,
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                    SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      //Fintil.DateFormat.yMMMMEEEEd().format(coreMainModel.DateCreated!)
                                      formatDate(coreMainModel.DateCreated!
                                              .toLocal()) +
                                          ' | ' +
                                          coreMainModel.Index.toString(),
                                      textDirection: TextDirection.rtl,
                                      style: TextStyle(
                                          color: ColorsConstant.graniteGray2,
                                          height: 1.2,
                                          fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                              // Column(
                              //   crossAxisAlignment: CrossAxisAlignment.start,
                              //   children: [
                              //     Text(
                              //       "كرار الحسناوي",
                              //       style: TextStyle(fontWeight: FontWeight.bold),
                              //     ),
                              //     Text(
                              //       "منذ 3 أيام",
                              //       style: TextStyle(color: Colors.grey, fontSize: 12),
                              //     ),
                              //   ],
                              // ),
                            ),

                            // --- START: Row containing the modified image display and popup menu ---
                            Row(
                              children: [
                                // Use ClipRRect for rounded corners
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                      8.0), // Keep the rounding
                                  child: Container(
                                    width: 42, // Keep dimensions
                                    height: 42,
                                    color: Colors.grey[200], // Background color
                                    child: (carLogoUrl !=
                                            null) // Check if we found a car logo URL
                                        ? Image.network(
                                            // Display Car Brand Logo
                                            carLogoUrl, // Use the car logo URL
                                            width: 44,
                                            height: 44,
                                            // Use BoxFit.contain for logos to prevent unwanted cropping
                                            fit: BoxFit.contain,
                                            headers: {
                                                'Content-Type':
                                                    'application/json; charset=UTF-8',
                                                'x-auth-token':
                                                    token.toString(),
                                              }, loadingBuilder:
                                                (BuildContext context,
                                                    Widget child,
                                                    ImageChunkEvent?
                                                        loadingProgress) {
                                            // Same loading indicator
                                            if (loadingProgress == null)
                                              return child;
                                            return Center(
                                              child: SizedBox(
                                                width: 20,
                                                height: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2.0,
                                                  value: loadingProgress
                                                              .expectedTotalBytes !=
                                                          null
                                                      ? loadingProgress
                                                              .cumulativeBytesLoaded /
                                                          loadingProgress
                                                              .expectedTotalBytes!
                                                      : null,
                                                ),
                                              ),
                                            );
                                          }, errorBuilder:
                                                (context, error, stackTrace) {
                                            // Fallback icon if car logo fails to load
                                            print(
                                                "Error loading car logo network image: $error");
                                            return Icon(
                                                Icons
                                                    .directions_car_filled_outlined,
                                                size: 30,
                                                color: Colors.grey[600]);
                                          })
                                        : Image.asset(
                                            // Fallback if car logo URL is null (use default asset)
                                            "assets/icons/gallery.png", // Or another default car icon asset?
                                            width: 44,
                                            height: 44,
                                            fit: BoxFit.cover, // Or contain?
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                            print(
                                                "Error loading fallback asset: $error");
                                            // Fallback if the asset itself fails
                                            return Icon(
                                                Icons
                                                    .image_not_supported_outlined,
                                                size: 30,
                                                color: Colors.grey[600]);
                                          }),
                                  ),
                                ),
                                // --- END: Modified image display part ---

                                // Keep the PopupMenu logic
                                checkOwner.checkOwnerByIDForCore(
                                        userAppMain, coreMainModel)
                                    ? _buildPopupMenu(context)
                                    : BuildPopupMenuForFeedBack(
                                        context,
                                        coreMainModel,
                                        expandedAsk: true,
                                        callback: (action, model) {
                                          // ... (existing callback logic) ...
                                          if (action == 'feedback') {
                                            print(
                                                'Feedback selected for: ${model.Title}');
                                          } else if (action == 'expand') {
                                            Navigator.of(context)
                                                .push(MaterialPageRoute(
                                              builder: (context) =>
                                                  DetailsAskItemPage(
                                                key: key,
                                                IsStore: IsStore,
                                                role: role,
                                                idUSer: idUSer,
                                                coreMainModel: coreMainModel,
                                                index: index,
                                                userAppMain: userAppMain,
                                                token: token,
                                                imagePath:
                                                    imagePath, // Ensure this is still relevant or updated
                                                gSpecialLocalDataProvider:
                                                    gSpecialLocalDataProvider,
                                                titleValueProperty:
                                                    titleValueProperty,
                                                titleDepartment:
                                                    titleDepartment,
                                                titleCategory: titleCategory,
                                              ),
                                            ));
                                          }
                                        },
                                      )
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(right: 16.0, left: 16),
                          child: ExpandableText(
                            text:
                                '${titleDepartment} : ${coreMainModel.Title.toString()}',
                            //"احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي,احتاج الى مساعدة في اصلاح سيارتي"
                          ),
                        ),
                        SizedBox(height: 10),
                        coreMainModel.ListMedia!.length > 0
                            ? ImageCarousel(
                                coreMainModelFormData: coreMainModel)
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                ),
                convMessageModel.id.toString().isNotEmpty
                    ? LastReplayMessage(
                        howSay:
                            '${(IsStore == convMessageModel.SenderID.toString() || idUSer == convMessageModel.SenderID.toString()) ? "انا : " : "هو : "}',
                        lastReplayText: '${convMessageModel.msg_Content}',
                      )
                    : SizedBox.shrink(),
                if (hasWorkshopReply)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 8, bottom: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.withOpacity(0.35)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'رد الورشة:',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          replyText,
                          style: const TextStyle(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                // Divider(),
                Row(
                  children: [
                    Expanded(
                        child:
                            // ElevatedButton(
                            //   onPressed: () {
                            //     ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
                            //   },
                            //   style: ElevatedButton.styleFrom(
                            //     backgroundColor: Colors.grey, // Background color
                            //     foregroundColor: Colors.black, // Text and icon color
                            //     shape: RoundedRectangleBorder(
                            //       borderRadius: BorderRadius.circular(8),
                            //     ),
                            //     padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            //   ),
                            //   child: Row(
                            //     mainAxisSize: MainAxisSize.min,
                            //     children: [
                            //       Icon(Icons.reply),
                            //       SizedBox(width: 5),
                            //       Text( '${(IsStore==coreMainModel.StoreId.toString() || idUSer==coreMainModel.UserId.toString() )? "الردود" : "رد"}',),
                            //     ],
                            //   ),
                            // ),
                            ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              MyUsersApp_Provider userProviderTst =
                                  Provider.of<MyUsersApp_Provider>(context,
                                      listen: false);
                              if (userProviderTst.userApp.id
                                  .toString()
                                  .isEmpty) {
                                navigateGeustUserToLoginOrCreateAccount(
                                    context);
                              } else {
                                //_handleReplyPress(context),
                                showBottomSheetTBH(
                                  context,
                                  coreMainModel,
                                  (id) => _handleReplyPress(
                                      context), // Pass the function as an argument
                                  (model) => _handleWhatsAppTap(
                                      context, model), // Pass the function
                                );
                              }
                            },

                      // onPressed: () {
                      //   ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
                      // },
                      style:
                          // isSelected?
                          // ElevatedButton.styleFrom(
                          //   backgroundColor:   Colors.white  ,
                          //   shape: RoundedRectangleBorder(
                          //     borderRadius: BorderRadius.circular(10),
                          //   ),
                          //   // padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                          // )
                          //     :
                          OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: BorderSide(color: Colors.black, width: 0.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 0),
                      child: isLoading
                          ? CircularProgressIndicator(
                              color: Colors.black,
                              strokeWidth: 2,
                            )
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.reply,
                                  color: Colors.black,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  '${(IsStore == coreMainModel.StoreId.toString() || idUSer == coreMainModel.UserId.toString()) ? "الردود" : "رد"}',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                    )),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    return PopupMenuButton<String>(
      color: Colors.white,
      onSelected: (String value) {
        if (value == 'details') {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => DetailsAskItemPage(
              key: key,
              IsStore: IsStore,
              role: role,
              idUSer: idUSer,
              coreMainModel: coreMainModel,
              index: index,
              userAppMain: userAppMain,
              token: token,
              imagePath: imagePath,
              gSpecialLocalDataProvider: gSpecialLocalDataProvider,
              titleValueProperty: titleValueProperty,
              titleDepartment: titleDepartment,
              titleCategory: titleCategory,
            ),
          ));
        } else if (value == 'Edit') {
          // AddADSFunServicesG(context, 2, coreMainModel, false);
          AddASKFunServicesG(
              context,
              2,
              coreMainModel,
              false,
              coreMainModel.DepartmentId.toString(),
              coreMainModel.Governorate.toString(),
              coreMainModel.Phone_Contact.toString(),
              'AskStage');
        } else if (value == 'Delete') {
          _showDeleteDialog(context);
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          _buildPopupMenuItem('details', Icons.expand, 'التفاصيل'),
          _buildPopupMenuItem('Edit', Icons.edit, 'تعديل'),
          _buildPopupMenuItem('Delete', Icons.remove, 'حذف'),
        ];
      },
    );
  }

  PopupMenuItem<String> _buildPopupMenuItem(
      String value, IconData icon, String text) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(text),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text('حذف المادة'),
            content: Text('هل انت متاكد من عملية الحذف؟'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('تراجع'),
              ),
              TextButton(
                onPressed: onRemove,
                child: Text('حذف', style: TextStyle(color: Colors.redAccent)),
              ),
            ],
          ),
        );
      },
    );
  }
}
