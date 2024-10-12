import 'package:juhacar/constants.dart';
import 'package:juhacar/model/droped_file.dart';
import 'package:juhacar/provider/ViewEditAvatar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'DroppedFileWidget.dart';
import 'uploadstage.dart';
import 'viweStagePage.dart';
class MainUploadStageGCES extends StatefulWidget {
  const MainUploadStageGCES({Key? key}) : super(key: key);

  @override
  _MainUploadStageGCESState createState() => _MainUploadStageGCESState();
}

class _MainUploadStageGCESState extends State<MainUploadStageGCES> {
  DroppedFile? droppedFilefile;

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    return
      Container(
           height: _size.width<630? 800: 400,
         width:600,
         // height:cart.vieweditFlage==false?200: 400,
          margin: EdgeInsets.only(top: defaultPadding),
          padding: EdgeInsets.all(defaultPadding),
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
            borderRadius: const BorderRadius.all(
              Radius.circular(defaultPadding),
            ),
          ),
          child:
          Consumer<ViewEditAvatarProvider>(
            builder: (context, cart, child) {
              return
                Container(
                  //height:cart.vieweditFlage==false?200: 400,
                  child:
                  cart.vieweditFlage==false
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children:
                          viewStageWids()
                        )
                      :
                  _size.width<630?
                  Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children:
                      uploadStageWids()
                  )
                 : Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children:uploadStageWids(),)
                );
            },
          )

      ) ;

  }


  List<Widget> viewStageWids(){
    List<Widget> lw = [];

    lw.add(ViewStagePageGCES());
    lw.add(SizedBox(height: defaultPadding));
    return lw;

  }

  List<Widget> uploadStageWids(){
    List<Widget> lw = [];
    lw.add(DroppedFileWidget(file: droppedFilefile));
    lw.add(UploadSettingImageWedGCES(  onDroppedFile: (file)=>setState((){this.droppedFilefile=file;})));

    // lw.add(SizedBox(height: defaultPadding));

    return lw;

  }

}
