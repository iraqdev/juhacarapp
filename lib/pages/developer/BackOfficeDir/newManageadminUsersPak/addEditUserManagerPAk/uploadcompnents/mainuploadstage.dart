import 'package:juhacar/constants.dart';
import 'package:juhacar/model/droped_file.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:provider/provider.dart';
import 'DroppedFileWidget.dart';
import 'uploadstage.dart';
import 'viweStagePage.dart';
class MainUploadStage extends StatefulWidget {
  const MainUploadStage({Key? key}) : super(key: key);

  @override
  _MainUploadStageState createState() => _MainUploadStageState();
}

class _MainUploadStageState extends State<MainUploadStage> {
  DroppedFile? droppedFilefile;

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    final provider =
    Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);
    return
      Container(
           height: 400 ,
           width:OrganizationWidthCartAddIn4xx - (defaultPadding*2),
         // height:cart.vieweditFlage==false?200: widthCartAddInOrganization4xx,
          margin: EdgeInsets.only(top: defaultPadding),
          padding: EdgeInsets.all(defaultPadding),
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
            borderRadius: const BorderRadius.all(
              Radius.circular(defaultPadding),
            ),
          ),
          child:

                Container(
                  //height:cart.vieweditFlage==false?200: widthCartAddInOrganization4xx,
                  child:
                  provider.viewMainAddEdit==1?
                  Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children:
                          AddMode()
                        )
                      :
                  Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children:
                      EditMode()
                  )

                )


      ) ;

  }


  List<Widget> EditMode(){
    print('EditMode');
    List<Widget> lw = [];

    lw.add(ViewStagePage());
    // lw.add(UploadSettingImageWed(  onDroppedFile: (file)=>setState(()=>{this.droppedFilefile=file})));
    return lw;

  }

  List<Widget> AddMode(){
    print('AddMode');
    List<Widget> lw = [];
    lw.add(DroppedFileWidget(file: droppedFilefile));
    // lw.add(UploadSettingImageWed(  onDroppedFile: (file)=>setState(()=>{this.droppedFilefile=file})));

    return lw;

  }

}
