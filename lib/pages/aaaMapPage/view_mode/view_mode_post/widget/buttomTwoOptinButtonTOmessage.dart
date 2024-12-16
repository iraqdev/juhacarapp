

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/FunServices/sendWhatsAppMessage.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/pages/aaaMapPage/message/toWhere.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';


typedef OnJuhaCarTap = void Function(String id);
typedef OnWhatsAppTap = void Function(CoreMainModel coreMainModel);

void showBottomSheetTBH(
    BuildContext context,
    CoreMainModel coreMainModel,
    OnJuhaCarTap onJuhaCarTap,
    OnWhatsAppTap onWhatsAppTap,
    ) {
  showModalBottomSheet(
    context: context,
    builder: (BuildContext context) {
      return Container(
        height: 170,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text('مراسلة باستخدام'),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                GestureDetector(
                  onTap: () {
                    onJuhaCarTap(coreMainModel.id.toString());
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 120,
                    width: 120,
                    child: Column(
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SvgPicture.asset(
                              ImageLinksConstant.messageIcon,
                              fit: BoxFit.contain, // SVG will fit within the container
                            ),
                          ),
                        ),
                        const Text('JuhaCar')
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    onWhatsAppTap(coreMainModel);
                    Navigator.pop(context);
                  },
                  child: Container(
                    height: 120,
                    width: 120,
                    child: Column(
                      children: [
                        Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SvgPicture.asset(
                              ImageLinksConstant.whatsappnew,
                              color: Colors.white,

                              fit: BoxFit.contain, // SVG will fit within the container
                            ),
                          ),
                        ),
                        const Text('WhatsApp')
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

// void showBottomSheetTBH(BuildContext context,CoreMainModel coreMainModel) {
//   showModalBottomSheet(
//     context: context,
//     builder: (BuildContext context) {
//       return Container(
//         height: 170,
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//
//           children: [
//             Text('مراسلة باستخدام'),
//             SizedBox(height: 8,),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround, // Distribute buttons evenly
//               children: <Widget>[
//                 GestureDetector(
//                   onTap: () {
//                     // Action for the first button
//                     ToWhereListOrRoomFromIneerOurOuter(coreMainModel.id.toString());
//                     Navigator.pop(context); // Close the bottom sheet
//                   },
//                   child: Container(
//                     height: 120,
//                     width: 120,
//                     child: Column(
//                       children: [
//                         Container(height: 70,width: 70,
//                           decoration: BoxDecoration(
//                             color: Colors.red,
//                             borderRadius: BorderRadius.circular(12), // Add circular edges
//                           ),
//                           child: Container(
//                               height: 50,width: 50,
//                               child: SvgPicture.asset(ImageLinksConstant.messageIcon, fit: BoxFit.scaleDown,)),),
//                         Text('JuhaCar')
//                       ],
//                     ),
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     if(coreMainModel.AddEditMode==2){
//                       String title = coreMainModel.Title.toString();
//                       String description = coreMainModel.Title.toString() ;
//                       String mediaUrl = coreMainModel.ListMedia!.firstWhere(
//                               (element) => element.ViewerType == 'Image',
//                           orElse: () => CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID())
//                       ).MediaPath!.filename.toString() ;
//                       const typeMedia = "image";
//                       String phoneNumber = coreMainModel.Phone_Contact.toString();
//                       // Check if phoneNumber is not empty or null
//                       if (phoneNumber.isEmpty || phoneNumber == "null") {
//                         // If there's no phone number, show a notification (for example, using a SnackBar)
//                         ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text('You don\'t have a number'))
//                         );
//                       } else {
//                         // If phoneNumber exists, proceed to send the WhatsApp message
//                         sendWhatsAppMessage(phoneNumber, title,description,mediaUrl,typeMedia);
//
//                       }
//                     }
//                     Navigator.pop(context); // Close the bottom sheet
//                   },
//                   child: Container(
//                     height: 120,
//                     width: 120,
//                     child: Column(
//                       children: [
//                         Container(height: 70,width: 70,
//                             decoration: BoxDecoration(
//                             color: Colors.green,
//                             borderRadius: BorderRadius.circular(12), // Add circular edges
//                             ),
//                             child: Container(
//                                         height: 50,width: 50,
//                                         child: SvgPicture.asset(ImageLinksConstant.whatsappnew,color: Colors.white,fit: BoxFit.contain,)),),
//                         Text('WhatsApp')
//                       ],
//                     ),
//                   ),
//                 ),
//
//               ],
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }