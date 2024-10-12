
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditInfoMid/EditMyInfo.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

import 'EditInfoMid/EditimageProfileScreen.dart';
class EditProfileScreen extends StatelessWidget {
    EditProfileScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//
//     );
//   }
// }
//
// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({Key? key}) : super(key: key);
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {

  // late MyUsersApp_Provider userBufferProviderX;
  // late UserApp userApp;

  // XFile? _imageFile;
  // @override
  // void initState() {
  //   super.initState();
  //   // userBufferProviderX= Provider.of<MyUsersApp_Provider>(context, listen: false);
  //   // userApp = userBufferProviderX.userApp;
  // } // =
  // Provider.of<MyUsersApp_Provider>(context, listen: false);


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor:Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: const Text(
            "البيانات الشخصية",
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28),
          ),
          leading:
            IconButton(onPressed: (){Navigator.of(context).pop();}, icon: Icon(Icons.arrow_back_rounded))
          ,
        ),
        body: SingleChildScrollView(
          // يتيح للمحتوى التحرك عندما تظهر لوحة المفاتيح
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom, // Padding ديناميكي بناءً على لوحة المفاتيح
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EditimageProfileScreen(),
                const SizedBox(
                  height: 45,
                ),
                Consumer<MyUsersApp_Provider>(
                  builder: (context, cart, child) {
                    return
                      textAndTitle(title: "الاسم الكامل", subTitle:(cart.userApp.NameUser != null && cart.userApp.NameUser !=  cart.userApp.MobileUser) ? cart.userApp.NameUser : ""
                        ,onPress: (){
                          // editInfo==true?
                          // showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                          //     :
                        showModalBottomSheet<void>(
                          context: context,
                          isScrollControlled: true, // يتيح التحكم في التمرير بناءً على لوحة المفاتيح
                          builder: (BuildContext context) {
                            return Directionality(
                              textDirection: TextDirection.rtl,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  bottom: MediaQuery.of(context)
                                      .viewInsets
                                      .bottom, // لتجنب التغطية من قبل لوحة المفاتيح
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    // إضافة العنوان هنا
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: Colors.blue, // لون خلفية العنوان
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(15.0),
                                          topRight: Radius.circular(15.0),
                                        ),
                                      ),
                                      child: const Text(
                                        "تعديل المعلومات",
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    // محتوى BottomSheet
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Center(
                                        child: EditMyInfo(fieldForEdit: 'NameUser'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                    }
                    );
                  },
                ),
                Consumer<MyUsersApp_Provider>(
                  builder: (context, cart, child) {
                    return  textAndTitle(title: "المحافظة", subTitle:cart.userApp.RegionCode != null ? cart.userApp.RegionCode : ""
                        ,onPress: (){
                          // editInfo==true?
                          // showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                          //     :
                          showModalBottomSheet<void>(
                            context: context,
                            builder: (BuildContext context) {
                              return Directionality(
                                textDirection: TextDirection.rtl,
                                child:  Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    // Header
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: Colors.blue, // لون خلفية العنوان
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(15.0),
                                          topRight: Radius.circular(15.0),
                                        ),
                                      ),
                                      child: const Text(
                                        "تعديل المعلومات",
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    // Edit Info Content
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Center(
                                        child: EditMyInfo(fieldForEdit: 'RegionCode'),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        );
                  },
                ),
                // Consumer<MyUsersApp_Provider>(
                //   builder: (context, cart, child) {
                //     return  textAndTitle(title: "FullAddress", subTitle:cart.userApp.FullAddress != null ? cart.userApp.FullAddress : ""
                //         ,onPress: (){
                //           // editInfo==true?
                //           // showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                //           //     :
                //           showModalBottomSheet<void>(
                //             context: context,
                //             builder: (BuildContext context) {
                //               return Container(
                //                 // height: 200,
                //                 color: Colors.amber,
                //                 child: Center(
                //                   child:   EditMyInfo(fieldForEdit: 'FullAddress',),
                //                 ),
                //               );
                //             },
                //           );
                //         }
                //         );
                //   },
                // ),
                // Consumer<MyUsersApp_Provider>(
                //   builder: (context, cart, child) {
                //     print(cart.userApp.GenderUser);
                //     print(cart.userApp.GenderUser);
                //     return  textAndTitle(title: "Gender", subTitle:cart.userApp.GenderUser != null ? cart.userApp.GenderUser : ""
                //         ,onPress: (){
                //           // editInfo==true?
                //           // showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                //           //     :
                //           showModalBottomSheet<void>(
                //             context: context,
                //             builder: (BuildContext context) {
                //               return Container(
                //                 // height: 200,
                //                 color: Colors.amber,
                //                 child: Center(
                //                   child:
                //                   EditMyInfo(fieldForEdit: 'GenderUser',)
                //                   // Column(
                //                   //   mainAxisAlignment: MainAxisAlignment.center,
                //                   //   mainAxisSize: MainAxisSize.min,
                //                   //   children: <Widget>[
                //                   //     const Text('Modal BottomSheet'),
                //                   //     ElevatedButton(
                //                   //       child: const Text('Close BottomSheet'),
                //                   //       onPressed: () => Navigator.pop(context),
                //                   //     ),
                //                   //   ],
                //                   // ),
                //                 ),
                //               );
                //             },
                //           );
                //         }
                //         );
                //   },
                // ),
                // Consumer<MyUsersApp_Provider>(
                //   builder: (context, cart, child) {
                //     return  textAndTitle(title: "Phone number", subTitle:cart.userApp.MobileUser != null ? cart.userApp.MobileUser : ""
                //         ,onPress: (){
                //           showModalBottomSheet<void>(
                //             context: context,
                //             builder: (BuildContext context) {
                //               return Container(
                //                 // height: 200,
                //                 color: Colors.amber,
                //                 child: Center(
                //                   child:
                //                   Column(
                //                     mainAxisAlignment: MainAxisAlignment.center,
                //                     mainAxisSize: MainAxisSize.min,
                //                     children: <Widget>[
                //                       const Text('لايمكن تغيير الرقم'),
                //                       ElevatedButton(
                //                         child: const Text('عودة'),
                //                         onPressed: () => Navigator.pop(context),
                //                       ),
                //                     ],
                //                   ),
                //                 ),
                //               );
                //             },
                //           );
                //         }
                //         );
                //   },
                // ),
                // Consumer<MyUsersApp_Provider>(
                //   builder: (context, cart, child) {
                //     return  textAndTitle(title: "Language", subTitle:cart.userApp.LangApp != null ? cart.userApp.LangApp : ""
                //         ,onPress: (){
                //           // editInfo==true?
                //           // showSnackBar(context, 'توجد عملية تحديث غير منتهية')
                //           //     :
                //           showModalBottomSheet<void>(
                //             context: context,
                //             builder: (BuildContext context) {
                //               return Container(
                //                 // height: 200,
                //                 color: Colors.amber,
                //                 child: Center(
                //                   child:
                //                   EditMyInfo(fieldForEdit: 'LangApp',),
                //                 ),
                //               );
                //             },
                //           );
                //         }
                //         );
                //   },
                // ),
               //userBufferProvider.userApp.NameUser),
               //  textAndTitle(title: "Region", subTitle: "UnKown"),
              //  textAndTitle(title: "Gender", subTitle: "UnKown"),
                // textAndTitle(title: "Email", subTitle: userBufferProvider.userApp.EmailUser),
                // textAndTitle(title: "Phone number", subTitle: userApp.MobileUser),
                // textAndTitle(title: "Language", subTitle: "English"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget textAndTitle({title, subTitle,onPress}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
          margin: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
              const SizedBox(height: 2,),
              Text(
                subTitle,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
            ],
          ),
        ),

            IconButton(


                onPressed: onPress

            , icon:Icon(Icons.edit) )
          ],),

        const Divider(
          thickness: 2,
          color: Color(0xFF333533),
        ),
      ],
    );
  }







}
