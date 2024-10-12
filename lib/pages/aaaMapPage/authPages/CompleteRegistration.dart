//CompleteRegistration


import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditInfoMid/EditMyInfo.dart';
import 'package:juhacar/pages/aaaMapPage/profile/EditProfile/EditInfoMid/EditimageProfileScreen.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart';

class CompleteRegistrationPage extends StatefulWidget {
  const CompleteRegistrationPage({Key? key}) : super(key: key);

  @override
  State<CompleteRegistrationPage> createState() =>
      _CompleteRegistrationPageState();
}

class _CompleteRegistrationPageState extends State<CompleteRegistrationPage> {
  bool itsMostEditInfo = false; // Track if user needs to edit info

  // Check if user info is complete
  checkInfo(BuildContext context) {
    MyUsersApp_Provider myUsersApp_Provider =
    Provider.of<MyUsersApp_Provider>(context, listen: false);

    Map<String, dynamic>? urlImageAvatar =
        myUsersApp_Provider.userApp.urlImageAvatar;
    String? NameUser = myUsersApp_Provider.userApp.NameUser;
    String? RegionCode = myUsersApp_Provider.userApp.RegionCode;

    itsMostEditInfo = false; // Reset the flag

    // Check if any of the required fields is missing
    if (urlImageAvatar == null || urlImageAvatar['filename'].toString().isEmpty) {
      itsMostEditInfo = true;
    }
    if (NameUser == null || NameUser.isEmpty) {
      itsMostEditInfo = true;
    }
    if (RegionCode == null || RegionCode.isEmpty) {
      itsMostEditInfo = true;
    }

    setState(() {
      // Update the UI
    });
  }

  @override
  void initState() {
    super.initState();
    checkInfo(context); // Check info when the page loads
  }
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
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 22),
          ),
          // leading:
          // IconButton(onPressed: (){Navigator.of(context).pop();}, icon: Icon(Icons.arrow_back_rounded))
          // ,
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
                                              fontSize: 16,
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
                                          fontSize: 14,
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

              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {
              checkInfo(context);
              Future.delayed(new Duration(milliseconds: 300));
              if (itsMostEditInfo) {

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('البيانات  غير مكتملة')),
                );
              } else {
                // Handle action when info is complete
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: itsMostEditInfo ? Colors.red : Colors.green, // Change color based on completion status
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              itsMostEditInfo
                  ? 'الرجاء إكمال المعلومات الشخصية'
                  : 'تم إكمال التسجيل',
              style: const TextStyle(fontSize: 14,color: Colors.white),
            ),
          ),
        ),
    )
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
                    style: const TextStyle(color: Colors.black, fontSize: 14),
                  ),
                  const SizedBox(height: 2,),
                  Text(
                    subTitle,
                    style: const TextStyle(color: Colors.black, fontSize: 14),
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
