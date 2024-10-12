import 'package:flutter/material.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:provider/provider.dart';
import 'listMayCar.dart';
import 'mainAddEditUploadPage.dart';
class MyCarMainPAge extends StatelessWidget {
  const MyCarMainPAge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            "My Car",
            style: TextStyle(
                color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 28),
          ),
        ),
        body:


        Consumer<GeneralProvider_provider>(
        builder: (context, cart, child) {
      return
      // row expanded remove
        SingleChildScrollView(
          child: Column(
            children: [

              // if (cart.viewATitlePropertyForAllAppModelAddEdit==0)
                SizedBox(height: defaultPadding),
              if (cart.viewMyVehicleModelAddEdit==0)
                ListViewDataMyVehicleModelPage(),
              if (cart.viewMyVehicleModelAddEdit>0)
                MainAddEditUploadMyVehicleModelPage(),


            ],
          ),
        );
    })

    );
  }
}


