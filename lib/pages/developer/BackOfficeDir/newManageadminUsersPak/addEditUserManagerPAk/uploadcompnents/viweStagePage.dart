import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/OrganizationModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';

import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewStagePage extends StatefulWidget {
  const ViewStagePage({Key? key}) : super(key: key);

  @override
  _ViewStagePageState createState() => _ViewStagePageState();
}

class _ViewStagePageState extends State<ViewStagePage> {

  @override
  Widget build(BuildContext context) {
    final manageUsersAppAddEditBuffer_Provider =
    Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);

    final myUsersApp_Provider =
    Provider.of<MyUsersApp_Provider>(context, listen: false);
    return
      // StreamBuilder<UserApp>(
      //   stream: dataBaseProvider().getuserAppStreemById(provider.userApp.id),
      //   builder: (BuildContext context, AsyncSnapshot<UserApp> snapshot) {
      //     return snapshot.hasData == true
      //         ?
          Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                        Stack(
                          children: [
                            Container(
                                decoration:
                                    new BoxDecoration(color: Colors.white),
                                alignment: Alignment.center,
                                height: 124,
                                width: 124,
                                child:
                                manageUsersAppAddEditBuffer_Provider.userApp.urlImageAvatar != null &&
                                    manageUsersAppAddEditBuffer_Provider.userApp.urlImageAvatar!['filename'] != null &&
                                    manageUsersAppAddEditBuffer_Provider.userApp.urlImageAvatar!['filename'].toString().trim().isNotEmpty
                                    ? Image.network(
                                  '$imageload${manageUsersAppAddEditBuffer_Provider.userApp.urlImageAvatar.toString()}',
                                  fit: BoxFit.fitHeight,
                                  headers: {
                                    'Content-Type': 'application/json; charset=UTF-8',
                                    'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                                  },
                                )
                                    :
                                Image.asset(
                                        "assets/juhacarimg/icon128.png",
                                  fit: BoxFit.fitHeight,

                                )
                                ),


                          ],
                        )

                  ],
                );
          //     :
          // Row(
          //         mainAxisAlignment: MainAxisAlignment.start,
          //         children: [
          //           Padding(
          //             padding: const EdgeInsets.all(8.0),
          //             child: Image.asset(
          //               "assets/webimg/avatarprofile/icons8-user-not-found-30.png",
          //               height: 124,
          //             ),
          //           )
          //
          //
          //         ],
          //       );
        // });
  }

}
