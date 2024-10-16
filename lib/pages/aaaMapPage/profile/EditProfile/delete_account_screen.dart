import 'dart:ui';

import 'package:juhacar/MyToFromServer/auth_service.dart';
//import 'package:juhacar/pages/AuthR/onboarding/onboarding_screen.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:provider/provider.dart';
//
// import 'package:cimaline/ARResources/shead_data/mycolors.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({Key? key}) : super(key: key);

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  AuthService authService = new AuthService();
  late MyUsersApp_Provider userBufferProvider;
  @override
  void initState() {
    super.initState();
    userBufferProvider= Provider.of<MyUsersApp_Provider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      // backgroundColor: MyRColors.backgroundColor,
      appBar: AppBar(
        // backgroundColor: MyRColors.backgroundColor,
        elevation: 0,
        title: const Text(
          "Delete account",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              margin:
              const EdgeInsets.only(left: 20, right: 20, top: 60, bottom: 40),
              child: Text(
                "To permanently remove your account, please enter your password",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ),

            const SizedBox(
              height: 40,
            ),
            Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: TextButton(
                style: ButtonStyle(
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            side: const BorderSide(color: Color(0xFFBA181B)))),
                    backgroundColor:
                    WidgetStateProperty.all<Color>(const Color(0xFFBA181B)),
                    padding: WidgetStateProperty.all<EdgeInsets>(
                        EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width / 5.5,
                            vertical: 10))),
                onPressed: () => showMyDialog(),
                child: const Text(
                  "Delete account",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
            Container(
              alignment: Alignment.center,
              margin:
              const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 40),
              child: Text(
                "When you click on the delete account button, your account will be permanently deleted",
                textAlign: TextAlign.center,
                style: TextStyle(color:Colors.black54, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  showMyDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          insetPadding: const EdgeInsets.only(left: 10, right: 10),
          backgroundColor: Colors.transparent,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: GradientBoxBorder(


                  gradient: LinearGradient(colors: [
                    const Color(0xFFB2B2B2).withOpacity(0.2),
                    const Color(0xFFB2B2B2),

                  ]),
                  width: 0.8,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin:Alignment.topRight,
                      end: Alignment.bottomLeft ,
                    colors: <Color>[
                      const Color(0xFF000000).withOpacity(0.2),

                      const Color(0xFFB2B2B2).withOpacity(0.0),




                    ],
                     stops: const [0.6,1.0],

                   ),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                height: 252,
                width: MediaQuery.of(context).size.width,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                     margin: const EdgeInsets.symmetric(horizontal: 24,vertical: 32),
                     child:  const Text(
                       textAlign: TextAlign.center, "Are you sure that your account will be permanently deleted?",
                       style: TextStyle(fontSize: 12,color: Colors.white,fontWeight:FontWeight.w400),
                     ),
                   ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 24),
                      child:     Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              // width: 160,
                              margin: const EdgeInsets.symmetric(horizontal:10),
                              child: TextButton(
                                style: ButtonStyle(
                                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                            side: const BorderSide(color: Color(0xFF4D5154)))),
                                    backgroundColor:
                                    WidgetStateProperty.all<Color>(const Color(0xFF4D5154)),
                                    padding: WidgetStateProperty.all<EdgeInsets>(
                                        const EdgeInsets.symmetric(
                            
                                            vertical: 10))),
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              // width: 160,
                              margin: const EdgeInsets.symmetric(horizontal: 10),
                              child: TextButton(
                                style: ButtonStyle(
                                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10.0),
                                            side: const BorderSide(color: Color(0xFFBA181B)))),
                                    backgroundColor:
                                    WidgetStateProperty.all<Color>(const Color(0xFFBA181B)),
                                    padding: WidgetStateProperty.all<EdgeInsets>(
                                        const EdgeInsets.symmetric(
                            
                                            vertical: 10))),
                                onPressed: () async {
                            
                                String id = userBufferProvider.userApp.id.toString();//
                                String token = userBufferProvider.userApp.token.toString();//
                            
                                 bool resB = await  authService.DeleteUser(id, token,context);
                                 if(resB==true){
                                   authService.logOut(context,true);
                                 }
                            
                            
                                Navigator.pop(context);
                                },
                                child: const Text(
                                  "Yes, Delete",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                       ),
                                ),
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),


                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
