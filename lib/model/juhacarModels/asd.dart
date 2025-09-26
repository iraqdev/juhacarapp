// import 'package:provider/provider.dart'; // Make sure provider is imported
// import 'dart:convert'; // Ensure jsonDecode is available if needed
//
// // Assuming your Provider and Model classes are imported correctly
// // import 'package:juhacar/provider/GSpecialLocalDataProvider.dart';
// // import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
// // import 'package:juhacar/model/juhacarModels/CoreDetailesModel.dart';
// // import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
//
// // ... Inside your Widget's build method or State class ...
//
// // Helper function to extract the car logo URL via the Provider
// String? _findCarLogoUrlViaProvider(
//     CoreMainModel? model,
//     GSpecialLocalDataProvider? dataProvider, // Get provider instance
//     String imageLoadPrefix) {
//
//   if (model?.ListAttributes == null || model!.ListAttributes!.isEmpty || dataProvider == null) {
//     // print("Debug: Missing coreModel.ListAttributes or dataProvider.");
//     return null;
//   }
//
//   try {
//     // 1. Find the 'MakeBrand' attribute in the coreModel
//     final makeBrandAttribute = model.ListAttributes!.firstWhere(
//           (attr) => attr.AProperty == 'MakeBrand',
//       orElse: () => null,
//     );
//
//     if (makeBrandAttribute == null || makeBrandAttribute.AValueId == null || makeBrandAttribute.AValueId!.isEmpty) {
//       // print("Debug: 'MakeBrand' attribute or its AValueId not found in coreModel.");
//       return null; // MakeBrand attribute or its ID is missing
//     }
//
//     final String makeBrandValueId = makeBrandAttribute.AValueId!;
//     // print("Debug: Found MakeBrand AValueId: $makeBrandValueId");
//
//
//     // 2. Search the provider's global list for the matching ID
//     if (dataProvider.lAValuePropertyForAllAppModel.isEmpty) {
//       // print("Debug: Provider's lAValuePropertyForAllAppModel list is empty.");
//       return null;
//     }
//
//     final globalValueItem = dataProvider.lAValuePropertyForAllAppModel.firstWhere(
//           (globalItem) => globalItem.id == makeBrandValueId,
//       orElse: () {
//         // print("Debug: No item found in provider list with ID: $makeBrandValueId");
//         return null; // Explicitly return null if not found
//       },
//     );
//
//     if (globalValueItem == null) {
//       return null; // No matching item found in the provider's list
//     }
//
//     // 3. Extract filename from the found global item's AValueLogo
//     if (globalValueItem.AValueLogo != null && globalValueItem.AValueLogo is Map) {
//       // AValueLogo is Map<dynamic, dynamic>? - Safely access 'filename'
//       final logoFilename = globalValueItem.AValueLogo!['filename']?.toString();
//
//       if (logoFilename != null && logoFilename.isNotEmpty) {
//         // 4. Construct the full URL
//         // print("Debug: Found logo filename: $logoFilename");
//         return '$imageLoadPrefix$logoFilename';
//       } else {
//         // print("Debug: Filename key missing or empty in AValueLogo map for ID: $makeBrandValueId");
//       }
//     } else {
//       // print("Debug: AValueLogo is null or not a Map for ID: $makeBrandValueId");
//     }
//
//   } catch (e, stackTrace) {
//     print("Error looking up car logo via provider: $e\n$stackTrace");
//   }
//
//   // Return null if any step failed or on error
//   return null;
// }
//
//
// // --- In your build method ---
// @override
// Widget build(BuildContext context) {
//   // Get the provider instance (use listen: false if not reacting to its changes here)
//   final gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
//
//   // Extract the car logo URL using the revised helper function
//   final String? carLogoUrl = _findCarLogoUrlViaProvider(
//     coreMainModel,
//     gSpecialLocalDataProvider,
//     imageload, // Your image base URL prefix variable
//   );
//   // print("Debug: Final carLogoUrl to use: $carLogoUrl"); // For debugging
//
//
//   return Row(
//     children: [
//       // --- First CircleAvatar and Text (Owner Info - Unchanged) ---
//       CircleAvatar( /* ... Owner Avatar ... */ ),
//       SizedBox(width: 10),
//       Expanded( /* ... Owner Name and Date ... */ ),
//
//       // --- START: Row containing the image (now potentially car logo) and popup menu ---
//       Row(
//         children: [
//           // Use ClipRRect for rounded corners
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8.0),
//             child: Container(
//               width: 44,
//               height: 44,
//               color: Colors.grey[200], // Background
//               child: (carLogoUrl != null) // Check if car logo URL was successfully found
//                   ? Image.network( // *** Display Car Brand Logo ***
//                   carLogoUrl,
//                   width: 44,
//                   height: 44,
//                   fit: BoxFit.contain, // Best fit for logos
//                   headers: {
//                     'Content-Type': 'application/json; charset=UTF-8',
//                     'x-auth-token': token.toString(),
//                   },
//                   loadingBuilder: (context, child, loadingProgress) {
//                     if (loadingProgress == null) return child;
//                     return Center(
//                       child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.0, value: loadingProgress.expectedTotalBytes != null ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! : null)),
//                     );
//                   },
//                   errorBuilder: (context, error, stackTrace) {
//                     print("Error loading car logo network image: $error");
//                     // Fallback icon if car logo fails to load
//                     return Icon(Icons.directions_car_filled_outlined, size: 30, color: Colors.grey[600]);
//                   }
//               )
//                   : Image.asset( // *** Fallback if car logo URL is null ***
//                   "assets/icons/gallery.png", // Your default placeholder asset
//                   width: 44,
//                   height: 44,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) {
//                     print("Error loading fallback asset: $error");
//                     // Fallback if the asset itself fails
//                     return Icon(Icons.image_not_supported_outlined, size: 30, color: Colors.grey[600]);
//                   }
//               ),
//             ),
//           ),
//           // --- END: Modified image display part ---
//
//           // Keep the PopupMenu logic exactly as before
//           checkOwner.checkOwnerByIDForCore(userAppMain, coreMainModel)
//               ? _buildPopupMenu(context)
//               : BuildPopupMenuForFeedBack(
//             context,
//             coreMainModel,
//             expandedAsk: true,
//             callback: (action, model) {
//               // ... (existing callback logic) ...
//               if (action == 'feedback') {
//                 print('Feedback selected for: ${model.Title}');
//               } else if (action == 'expand') {
//                 Navigator.of(context).push(MaterialPageRoute(
//                   builder: (context) =>
//                       DetailsAskItemPage(
//                         key: key,
//                         IsStore:  IsStore,
//                         role:role,
//                         idUSer:idUSer,
//                         coreMainModel: coreMainModel,
//                         index: index,
//                         userAppMain:userAppMain,
//                         token: token,
//                         imagePath: imagePath,
//                         gSpecialLocalDataProvider: gSpecialLocalDataProvider, // Pass provider if needed
//                         titleValueProperty:titleValueProperty,
//                         titleDepartment: titleDepartment,
//                         titleCategory: titleCategory,
//                       ),
//                 ));
//               }
//             },
//           )
//         ],
//       )
//       // --- END: Row containing image and popup ---
//     ],
//   );
// }