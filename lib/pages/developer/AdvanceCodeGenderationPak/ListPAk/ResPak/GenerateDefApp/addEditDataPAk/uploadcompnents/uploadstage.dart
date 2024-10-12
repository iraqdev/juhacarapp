import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class Generateuploadstage extends StatelessWidget {
  const Generateuploadstage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 900,
        width: double.infinity,
        decoration: BoxDecoration(color: Styles.defaultDarkWhiteColor),
        child: Consumer<ManageGenerateMod_Provider>(
            builder: (context, cart, child) {
              return SelectableText.rich(
                TextSpan(
                  children: buildFile(cart),
                ),
                style: TextStyle(
                    fontFamily: 'Menlo',
                    fontWeight: FontWeight.normal,
                    fontSize: 14),
                textAlign: TextAlign.left,
                onTap: () async =>
                await Clipboard.setData(ClipboardData(text: StrExm(cart,cart.NameClass))),

                // print('Tapped'),
                toolbarOptions: ToolbarOptions(copy: true, selectAll: true),
                showCursor: true,
                cursorWidth: 2,
                cursorColor: Colors.black,
                cursorRadius: Radius.circular(5),
              );
            }));
  }

  List<TextSpan> buildFile(ManageGenerateMod_Provider cart) {
    List<TextSpan> listTS = [];

    if (cart.NameClass != '') listTS.addAll(buildImport(cart));

    return listTS;
  }

  List<TextSpan> buildImport(ManageGenerateMod_Provider cart) {

    String res = StrExm(cart,cart.NameClass);
    return [
      TextSpan(text: res, style: TextStyle(color: Colors.white)),

    ];
  }
  String  StrExm(ManageGenerateMod_Provider cart ,String modelName){

    String smallModelName = modelName.toUnderNameClass();


    bool hasUpload =false;
    String fieldLogo ="";
    cart.ListgenerateMod.forEach((element) {

      if(element.ForUpload==true){
        hasUpload =true;
        fieldLogo =   element.NameVal.toString() ;
      }

    });
    return """ 


import 'package:juhacar/constants.dart';

import 'package:juhacar/model/droped_file.dart'; 
import 'package:juhacar/myService/FireBaseAPI.dart';
import 'package:juhacar/myService/basicInfo.dart';
import 'package:firebase_storage/firebase_storage.dart'; 
import 'package:flutter/material.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:nanoid/nanoid.dart';
import 'package:provider/provider.dart';

import 'package:juhacar/model/juhacarModels/${modelName}.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';


class UploadSettingImageWed extends StatefulWidget {
  final ValueChanged<DroppedFile> onDroppedFile;
  const UploadSettingImageWed({Key? key, required this.onDroppedFile})
      : super(key: key);

  @override
  _UploadSettingImageWedState createState() => _UploadSettingImageWedState();
}

class _UploadSettingImageWedState extends State<UploadSettingImageWed> {
  late DropzoneViewController controller1;
  String message1 = 'Drop something here';
  bool highlighted1 = false;
  final colorButton = Colors.green.shade300;
  bool viweEdit = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 180,
      width: 350,
      color: highlighted1 ? Colors.red : Colors.transparent,
      child: Stack(
        children: [
          buildZone1(context),
          Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cloud_upload,
                size: 60,
                color: Colors.white,
              ),
              Text('Drop Here or', textAlign: TextAlign.center),
              const SizedBox(height: 12),
              // Row(mainAxisAlignment: MainAxisAlignment.center,children: [
              //
              // ],),
              Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final events =
                          await controller1.pickFiles(multiple: false);
                      if (events.isEmpty) return;
                      accessFile(events.first);
                    },
                    label: Text('اضغط لتحديد الصورة'),
                    icon: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 0),
                      child: Icon(
                        Icons.search,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorButton,
                      textStyle: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  )),

              if(task == null )
              const SizedBox(height: 4),
              if(task == null )
              Text('اقصى حد ممكن رفعه خمسة ميكا بايت',style: TextStyle(color: Colors.redAccent,fontSize: 12),),
              if(task != null )
              const SizedBox(height: 4),
              if(task != null )
              buildUploadStatus(task!)
            ],
          )),
        ],
      ),
    );
  }

  Widget buildZone1(BuildContext context) => Builder(
        builder: (context) => DropzoneView(
            operation: DragOperation.copy,
            cursor: CursorType.grab,

            onCreated: (ctrl) => controller1 = ctrl,
            onLoaded: () => print('Zone 1 loaded'),
            onError: (ev) => print('Zone 1 error: \$ev'),
            onHover: () {
              setState(() => highlighted1 = true);
            },
            onLeave: () {
              setState(() => highlighted1 = false);
            },
            onDrop: accessFile),
      );
  var task; 
  Future accessFile(dynamic event) async {


//

  //

    // String mimeStr = lookupMimeType(_path);


    var Filename = await controller1.getFilename(event);
    var FileMIME = await controller1.getFileMIME(event);
    var FileSize = await controller1.getFileSize(event);

    var FileData = await controller1.getFileData(event);
    var FileUrl = await controller1.createFileUrl(event);

    var custom_length_id = nanoid(10);

    var fileType = FileMIME.split('/')[0];
    print('file type \$\{fileType}');
    print('File Size \$\{FileSize}');

    if(fileType.trim()!='image' || FileSize>6000000)
      return null;

    final provider =  Provider.of<GeneralProvider_provider>(context, listen: false);
    if (provider.view${modelName}AddEdit == 1) {


      print(custom_length_id + Filename);
      ${modelName} ${smallModelName} = provider.${smallModelName};
      ${smallModelName}.datatoUpload = FileData;
      ${smallModelName}.${fieldLogo} = (custom_length_id + Filename);

      provider.set${modelName}(${smallModelName});

      final droppedFile = DroppedFile(
          url: FileUrl,
          name: Filename,
          mime: FileMIME,
          bytes: FileSize,
          data: FileData);
      widget.onDroppedFile(droppedFile);

    } else {

      await FirebaseStorage.instance.refFromURL(provider.${smallModelName}.${fieldLogo}.toString()).delete();
      task = FireBaseAPI.UploadFile('\$appProfileFiles/\${custom_length_id + Filename}', FileData);
      setState(() {});
      if (task != null) {
        final snapshot = await task!.whenComplete(() => null);
        final urldownload = await snapshot.ref.getDownloadURL();
        BasicInfoFun _basicInfo = new BasicInfoFun();
        await _basicInfo.UpdateDBColDocDat(
            ${modelName}.staticNameCollection(),
            provider.${smallModelName}.id,
            {'${fieldLogo}': urldownload});

        print('download url \${urldownload.toString()}');
      }
      provider.setView${modelName}AddEdit(
          0, new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));
    }

    setState(() {
      highlighted1 = false;
    });
  }

  Widget buildUploadStatus(UploadTask task) => StreamBuilder<TaskSnapshot>(
        stream: task.snapshotEvents,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final snap = snapshot.data;
            final progress = snap!.bytesTransferred / snap.totalBytes;
            final percentage = (progress * 100).toStringAsFixed(2);
            return Text(
              '\${percentage} %',
              style: TextStyle(fontSize: 16, color: Colors.white),
            );
          } else {
            return Container();
          }
        },
      );
  Widget iconEdit() {
    return ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          backgroundColor: colorButton,
          shape: const BeveledRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(5))),
        ),
        onPressed: () async {
          print('enter preesd1');
          final events = await controller1.pickFiles(multiple: false);
          print('enter preesd2');
          if (events.isEmpty) return;

          print('enter preesd3');
          setState(() {
            viweEdit = true;
          });
        },
        icon: Icon(
          Icons.edit,
          size: 32,
          color: Colors.white,
        ),
        label: Text('Edit Avatar'));
  }
}



  """;
  }





}
