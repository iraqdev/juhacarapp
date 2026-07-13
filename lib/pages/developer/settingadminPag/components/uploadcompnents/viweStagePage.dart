import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/provider/ViewEditAvatar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

class ViewStagePageGCES extends StatefulWidget {
  const ViewStagePageGCES({Key? key}) : super(key: key);

  @override
  _ViewStagePageGCESState createState() => _ViewStagePageGCESState();
}

class _ViewStagePageGCESState extends State<ViewStagePageGCES> {
  bool showEditButton = false;
  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<ViewEditAvatarProvider>(context, listen: false);
    final myUsersApp_Provider =
    Provider.of<MyUsersApp_Provider>(context, listen: false);
    return
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          MouseRegion(
              onEnter: (_) {
                setState(() {
                  showEditButton = true;
                });
              },
              onExit: (_) {
                setState(() {
                  showEditButton = false;
                });
              },
              child:
              Stack(
                children: [
                  Container(
                      decoration:
                      new BoxDecoration(color: Colors.white),
                      alignment: Alignment.center,
                      height: 240,
                      child:
                      myUsersApp_Provider.userApp.id!.isNotEmpty
                          ?
                      Image.network( '${firebaseUploadPublicUrl(myUsersApp_Provider.userApp.urlImageAvatar.toString())}'
                        ,
                        fit: BoxFit.fitHeight,

                        headers: {
                          'Content-Type': 'application/json; charset=UTF-8',
                          'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                        },)

                          : Image.asset(
                        "assets/webimg/avatarprofile/icons8-user-not-found-30.png",
                        fit: BoxFit.cover,
                      )
                    // Image.network(used_car.imageUrl,fit: BoxFit.fill)
                  ),

                  if (showEditButton)
                    Positioned(
                        bottom: 1,
                        left: 5,
                        child: SizedBox(
                          // height: 80,
                            width: 230,
                            child: Row(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child:ElevatedButton(
                                    style: Styles.styleBtn,
                                    child: Text('تعديل'),
                                    onPressed: () {
                                      provider.setVieweditFlage(true);
                                    },
                                  ),
                                ),
                              ],
                            ))),

                ],
              ))

        ],
      ) ;
  }
  //BuildWidget();

  Widget buildDetails(file) {
    final style = TextStyle(fontSize: 20);

    return Container(
      width: 100,
      margin: EdgeInsets.only(left: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 98.0,
            child: Text(
              file.Competencies,
              style: style.copyWith(fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          SizedBox(
            width: 98.0,
            child: Text(
              file.mime,
              style: style,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          SizedBox(
            width: 98.0,
            child: Text(
              file.size,
              style: style,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
        ],
      ),
    );
  }
}
