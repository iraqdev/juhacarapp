import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import 'AddEditPak/MainAddEditPage.dart';
import 'uploadcompnents/mainuploadstage.dart';
class MainAddEditUploadPage extends StatelessWidget {
  const MainAddEditUploadPage({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;

    return


      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: OrganizationWidthCartAddIn4xx+200,
            padding: EdgeInsets.all(defaultPadding),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  "اضافة / تعديل",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // SizedBox(height: defaultPadding),
                // MainUploadStage(),
                SizedBox(height: defaultPadding),
                MainAddEditPage()
              ],
            ),
          ),
          // if (_size.width > (widthCartAddInOrganization4xx+ defaultPadding ))
          //   SizedBox(width:(_size.width - (widthCartAddInOrganization4xx+ defaultPadding))),
        ],
      );

  }


}
