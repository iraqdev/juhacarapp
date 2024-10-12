
import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'AddEditPak/MainAddEditPage.dart';
class MainAddEditUploadSettingCategoriesModelPage extends StatelessWidget {
  const MainAddEditUploadSettingCategoriesModelPage({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;

    return


      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: OrganizationWidthCartAddIn4xx,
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
                      "اضافة / تعديل",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),


                SizedBox(height: defaultPadding),
                MainAddEditSettingCategoriesModelPage()
              ],
            ),
          ),
          // if (_size.width > (widthCartAddInOrganization4xx+ defaultPadding ))
          //   SizedBox(width:(_size.width - (widthCartAddInOrganization4xx+ defaultPadding))),
        ],
      );

  }


}



