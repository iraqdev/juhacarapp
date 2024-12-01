


// import 'package:juhacar/model/juhacarModels/ConvMessageModel.dart';
//
// void _listenMessage(dynamic data) {
//   try{
//
//
//     if (data['typeAct'] == 'Add') {
//       print('add----add');
//       print(data['DataOpj'] );
//       ConvMessageModel msj =   ConvMessageModel.fromMap(  data['DataOpj'] );
//       print('id = ${msj.id}');
//       gCoreMainProvider.addMessageTochats(context,msj);
//       print(gCoreMainProvider.listConversationsModel.length);
//       // Insert the message into the JuhaDataBase
//       // JuhaDataBase.instance.create( msj)
//       gSpecialLocalDataProvider.replaceMessageIfCoreAndConversationMatch(msj).then((_) {
//         // Refresh the list in the provider after successful insertion
//         print('insert to light');
//       })
//           .catchError((error) {
//         // Handle potential database insertion errors
//         print('Error inserting message: $error');
//         // You might want to display an error message to the user or log the error
//       });
//     }else if (data['typeAct'] == 'delete') {
//       ConvMessageModel msj =   ConvMessageModel.fromMap( data['DataOpj'] );
//       gCoreMainProvider.removeMessageFromChats(msj);
//       // Delete the message from the JuhaDataBase
//       JuhaDataBase.instance.delete( msj.id??'',ConvMessageModel())
//           .then((_) {
//         // Refresh the list in the provider after successful deletion
//         gSpecialLocalDataProvider.getLocalMessageModel();
//       })
//           .catchError((error) {
//         // Handle potential database deletion errors
//         print('Error deleting message: $error');
//       });
//     }else if (data['typeAct'] == 'update') {
//       ConvMessageModel msj =   ConvMessageModel.fromMap(data['DataOpj'] );
//       gCoreMainProvider.updateMessageInChats(msj);
//
//       // Update the message in the JuhaDataBase
//       JuhaDataBase.instance.update(  msj)
//           .then((_) {
//         // Refresh the list in the provider after successful update
//         gSpecialLocalDataProvider.getLocalMessageModel();
//       })
//           .catchError((error) {
//         // Handle potential database update errors
//         print('Error updating message: $error');
//       });
//     }
//   }catch(exp){
//     print(exp.toString());
//   }
// }