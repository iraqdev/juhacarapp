
import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'AddEditPak/MainAddEditPage.dart';
class MainAddEditUploadSettingSchemaModelPage extends StatelessWidget {
    MainAddEditUploadSettingSchemaModelPage({Key? key}) : super(key: key);

  //final GlobalKey myKey = GlobalKey();

  @override
  Widget build(BuildContext context) {

    return


      Padding(
        padding: EdgeInsets.all(defaultPadding),
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.all(defaultPadding),
          decoration: BoxDecoration(
            color: secondaryColor,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "بناء مواصفات الفئة",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),


              SizedBox(height: defaultPadding),
              MainAddEditSettingSchemaModelPage()
            ],
          ),
        ),
      );

  }


}



