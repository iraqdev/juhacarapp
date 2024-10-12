import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class GenerateMainSpicaleAddEditPage extends StatelessWidget {
  const GenerateMainSpicaleAddEditPage({Key? key}) : super(key: key);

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
                onTap: () async => await Clipboard.setData(
                    ClipboardData(text: StrExm(cart, cart.NameClass))),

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
    String res = StrExm(cart, cart.NameClass);
    return [
      TextSpan(text: res, style: TextStyle(color: Colors.white)),
    ];
  }

  String getCompoBoxListTokenConvertStr(GenerateMod ele){
    String rt="""""";
    final lw = ele.ComBoxLocal.toString().split(",");
    final lwBom=lw.where((element) => element.isNotEmpty);

    lwBom.forEach((element) {
      rt+="""ldd${ele.NameVal}.add(CompoModel('${element.toString()}', '${element.toString()}'));\n""";
    });
    return rt;
  }
  String StrExm(ManageGenerateMod_Provider cart, String modelName) {
    String smallModelName = modelName.toUnderNameClass();

    bool hasUpload = false;
    String fieldUpload = "";
    String uploadWid = """""";

    String initLoadImageAhead = """ 
        """;


    //TypeAheadFromModel
    bool hasTypeAheadFromModel=false;

    //has has DateTime
    bool hasDateTime=false;
    //has AttachList
    bool hasAttachLis=false;
    //hasRichText
    bool hasRichText=false;
    //
    bool itParentForThisModel = false;
    String getDataAnyModelItemDropDwon = """ """;
    String listImport = """ """;
    String FutureGetParrent = """ """;
    bool hasCompoBoxLocal = false;
    String CompoBoxLocalSetSelect = """""";

    String forEnterWid = """""";


    //للتعامل مع ال richtext
    String getZefyrJsonEncode  =""" """;
    cart.ListgenerateMod.forEach((element) {
      //AllForEnterWid

      if (element.ForEnter == true) {


        if (element.itParentForThisModel == true) {



          if(element.TypeValVaildation=="TypeAheadFromModel"){
            forEnterWid += """ 
             Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: 
              ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!= null && ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.length>0?
              _build${element.NameVal}Field
              :
              Text('Load')
              ,
            ),
      """;
          }else{
            forEnterWid += """ 
             Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: 
              ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!= null && ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.length>0?
              _build${element.NameVal}Field
              :
              Text('Load')
              ,
            ),
      """;
          }
        }else if(element.TypeValVaildation=="AttachesTool") {
          hasAttachLis=true;//لغرض اضافة الامبورت مرة واحدة add import once time
          forEnterWid += """
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child:
               
               UploadListUrlAttach${element.NameVal}ProviderField
               (
                  title:
              ${smallModelName}FormData.getTransEnAr('${element.NameVal}',
                  AppLocalizations.of(context)!.localeName.toString())
              ),
            ),
      """;
        }

        else {
          forEnterWid += """
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _build${element.NameVal}Field,
            ),
      """;
        }


        if(element.TypeValVaildation=="RichTextTool"){

          hasRichText=true;

          initLoadImageAhead += """  
          if(${smallModelName}FormData.${element.NameVal}!.isNotEmpty){
          NotusDocument document${element.NameVal} =_load${element.NameVal}Document( ${smallModelName}FormData.${element.NameVal}.toString());
           _Zefyr${element.NameVal}controller= ZefyrController(document${element.NameVal}); 
           }
          """;
          getZefyrJsonEncode +=
          """
          ${smallModelName}FormData.${element.NameVal} = jsonEncode( _Zefyr${element.NameVal}controller.document);
                                   """;
        }

        //Parent future
        if (element.itParentForThisModel == true) {
          itParentForThisModel = true;
          if(element.TypeValVaildation=="TypeAheadFromModel"){
            initLoadImageAhead += """  
            _typeAhead${element.NameVal}Controller.text=  ${smallModelName}FormData.${element.NameVal}.toString();
                """;
            //import
            listImport += """ 
                           ${element.pathOfModelToFetchFromDataBaseToCompoBox}
                          """;

            //getDataItemModelForInital
            getDataAnyModelItemDropDwon += """
                                          getData${element.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon();
                                       """;

          }else{
            //import
            listImport += """
                                       ${element.pathOfModelToFetchFromDataBaseToCompoBox}
                                       """;

            //getDataItemModelForInital
            getDataAnyModelItemDropDwon += """
                                       getData${element.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon();
                                       """;

            CompoBoxLocalSetSelect += """
         ${smallModelName}FormData.${element.NameVal} = 'select';
        """;

            FutureGetParrent += """
      Future getData${element.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon()async {


      print('getData${element.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon');
  
      final DBProvider = Provider.of<dataBaseProvider>(context,listen: false);
  
      print('DBProvider');
  
      ldd${element.nameOfModelToFetchFromDataBaseToCompoBox} = await DBProvider.get${element.nameOfModelToFetchFromDataBaseToCompoBox}ServiceFutureList();
  
      if(ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!=null &&  ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.isNotEmpty)
      {
        buildlist${element.nameOfModelToFetchFromDataBaseToCompoBox}DropDownMenuItem();
      }
  
      }
      List<${element.nameOfModelToFetchFromDataBaseToCompoBox}>? ldd${element.nameOfModelToFetchFromDataBaseToCompoBox};
      List<DropdownMenuItem<${element.nameOfModelToFetchFromDataBaseToCompoBox}>> list${element.nameOfModelToFetchFromDataBaseToCompoBox}DropDownMenuItem = [];
    
      buildlist${element.nameOfModelToFetchFromDataBaseToCompoBox}DropDownMenuItem(){
        if(ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!=null &&  ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.isNotEmpty)
        {
          ${element.nameOfModelToFetchFromDataBaseToCompoBox} pm = new ${element.nameOfModelToFetchFromDataBaseToCompoBox}.fromMapID('select', ${element.nameOfModelToFetchFromDataBaseToCompoBox}.staticToJsonID());
          pm.id='select';
          pm.${element.nameOfFieldOFParentToShowInCompoBox} = 'select';
    
          ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.insert(0, pm);
          ldd${element.nameOfModelToFetchFromDataBaseToCompoBox}!.forEach((element) {
            DropdownMenuItem<${element.nameOfModelToFetchFromDataBaseToCompoBox}> fdpm =  new DropdownMenuItem<${element.nameOfModelToFetchFromDataBaseToCompoBox}>(
              value: element,
              child: 
                element.${element.nameOfFieldOFParentToShowInCompoBox}=='select'?
                Text(element.${element.nameOfFieldOFParentToShowInCompoBox}.toString(),
                    style: new TextStyle(color:Colors.grey,fontSize: 16))
                    :
                Text(element.${element.nameOfFieldOFParentToShowInCompoBox}.toString(),
                    style: new TextStyle(color:Colors.black,fontSize: 18)),
               
            );
    
            list${element.nameOfModelToFetchFromDataBaseToCompoBox}DropDownMenuItem.add(fdpm);
          });
          setState(() {
    
          });
        }
      }
      
      
    """;

          }

        }
        //end Parent

        // CompoBoxLocal
        if (element.TypeValVaildation == 'CompoBoxLocal') {
          hasCompoBoxLocal = true;
          // when Finde Compcobox set select;

          CompoBoxLocalSetSelect += """
          
          ${smallModelName}FormData.${element.NameVal} = 'select';
        """;
          initLoadImageAhead +=
          """
              ldd${element.NameVal} = [CompoModel('select', "select")];           
              ${getCompoBoxListTokenConvertStr(element)}
              """;
        }
        // End CompoBoxLocal

        if (element.ForUpload == true) {
          hasUpload = true;
          fieldUpload = element.NameVal.toString();
          uploadWid += """
              if (isNotHaveImage == true)
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: Text(
                  'رجاءً قم برفع الصورة',
                  style: TextStyle(color: Colors.redAccent, fontSize: 12),
                ),
              ),
            """;
        }

        if (element.TypeValVaildation == "TypeAheadWithImage") {
          initLoadImageAhead +=
          """ 
            getAssestPAth();
            _typeAhead${element.NameVal}Controller.text=  ${smallModelName}FormData.${element.NameVal}.toString();
                """;
        }
        if (element.TypeValue == "DateTime") {
          hasDateTime=true;
          // initLoadImageAhead += """
          //   getAssestPAth();
          //   _typeAhead${element.NameVal}Controller.text=  ${smallModelName}FormData.${element.NameVal}.toString();;
          //
          //       """;

          if (element.TypeValVaildation == "DateTool"){


            initLoadImageAhead += """
                _${element.NameVal}Controller.text = DateFormat.yMd().format(${smallModelName}FormData.${element.NameVal}!);
                  """;




          }
          if (element.TypeValVaildation == "TimeTool"){
            initLoadImageAhead += """
                 ${element.NameVal}TOD = TimeOfDay(hour:${smallModelName}FormData.${element.NameVal}!.hour,minute:${smallModelName}FormData.${element.NameVal}!.minute,  );
            _${element.NameVal}Controller.text = formatDate(
                DateTime(2022,4,21,${smallModelName}FormData.${element.NameVal}!.hour, ${smallModelName}FormData.${element.NameVal}!.hour),
                [hh, ':', nn, " ", am]).toString();
                  """;
          }
          if (element.TypeValVaildation == "DateTimeTool"){
            initLoadImageAhead += """
                ${element.NameVal}TOD = TimeOfDay(hour:${smallModelName}FormData.${element.NameVal}!.hour,minute:${smallModelName}FormData.${element.NameVal}!.minute,  );
                _${element.NameVal}Controller.text = formatDate(
                DateTime(2022,4,21,${smallModelName}FormData.${element.NameVal}!.hour, ${smallModelName}FormData.${element.NameVal}!.hour),
                [hh, ':', nn, " ", am]).toString();
                  """;
          }
        }
      }


    });

    if(hasDateTime==true){
      listImport += """
                       import 'package:date_format/date_format.dart';
                       import 'package:flutter/material.dart';
                       import 'package:intl/intl.dart';
                                       """;
    }
    if(hasAttachLis==true)
    {
      listImport += """
        import 'package:firebase_storage/firebase_storage.dart';
        import 'package:flutter/widgets.dart';
        import 'package:flutter_dropzone/flutter_dropzone.dart';
        import 'package:juhacar/myService/FireBaseAPI.dart';
        import 'package:nanoid/nanoid.dart';
        import 'package:url_launcher/url_launcher.dart';
                                       """;
    }

    if (hasRichText==true)
    {
      listImport += """import 'package:zefyrka/zefyrka.dart';
                                       """;
    }

    print('begin');

    return """ 
import 'dart:convert'; import 'package:juhacar/styles.dart';
 
import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:flutter_typeahead/cupertino_flutter_typeahead.dart';
// import 'package:firebase/firestore.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';

import 'package:juhacar/myService/FireBaseAPI.dart';

import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/myService/basicInfo.dart';

import 'package:juhacar/model/juhacarModels/${modelName}.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';

$listImport

import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class MainAddEdit${modelName}Page extends StatefulWidget {
  const MainAddEdit${modelName}Page({Key? key}) : super(key: key);

  @override
  _MainAddEdit${modelName}PageState createState() => _MainAddEdit${modelName}PageState();
}

class _MainAddEdit${modelName}PageState extends State<MainAddEdit${modelName}Page> {
  late ${modelName}
  ${smallModelName}FormData ;

  int AddEditMode = 0;
  
  ${hasUpload == true ? """
          bool isNotHaveImage = false;
          var task;
                          """ : """
                          """}

  bool beginSave=false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    
    
    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
 
  
    ${getDataAnyModelItemDropDwon}
    
    this.${smallModelName}FormData  = provider.${smallModelName};
    
    AddEditMode = provider.view${modelName}AddEdit;
    
    if (AddEditMode == 1) {

        ${CompoBoxLocalSetSelect}

    }
    ${initLoadImageAhead}
       
  }


  

${FutureGetParrent}

  @override
  Widget build(BuildContext context) {
    return Form(
      // <-- Add this widget. (Don't forget to close it!)
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
      key: _key, // <-- Add this line
      child: Container(
        alignment: Alignment.center,
        child: Column(
          children: <Widget>[
            
            ${uploadWid}
            
            ${forEnterWid}

            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildTypeAheadField,
            // ),


            SizedBox(height: defaultPadding),
            beginSave==true
                ?Image.asset('assets/loader.gif')
                :rowAction()
          ],
        ),
      ),
    );
  }

  /*

   ${commentField(cart)}
   */
   
   
   
   ${funBuildInpotTool(cart, modelName, smallModelName)}



 








 Widget rowAction() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid(AddEditMode == 1 ? "حفظ" : "حفظ", 1),
      ),
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid("الغاء", 2),
      )
    ]);
  }

  bool flag = false;

  Widget ActionWid(String title, int doCancel) {
    return Container(
      width: 180,
      height: 60,
      // margin: EdgeInsets.only(top: defaultPadding),
      // padding: EdgeInsets.all(defaultPadding),
      // decoration:BoxDecoration(
      //   border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
      //   borderRadius: const BorderRadius.all(
      //     Radius.circular(defaultPadding),
      //   ),
      //
      // ),

      child: ElevatedButton(
        onPressed: () {
          gotoAction(doCancel);
        },
        child: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: doCancel == 1
              ? flag
              ? Colors.greenAccent
              : Colors.green
              : flag
              ? Colors.redAccent
              : Colors.red, // This is what you need!
        ),
      ),
    );
  }

  Future gotoAction(int doCancel) async {
    setState(() {
      flag = !flag;
    });
    print('enter gotoAction');
    if (doCancel == 1) {
      _doRegister();
    } else if (doCancel == 2){
      final provider = Provider.of<GeneralProvider_provider>(
          context,
          listen: false);
     
      provider.setView${modelName}AddEdit(0,new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));
       

    }
  }


  BasicInfoFun basicInfoFun = new BasicInfoFun();
  Future _doRegister() async {
 
    final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    ${hasUpload == true ? """
        ${modelName} ${smallModelName}ToAddFromUpload = provider.${smallModelName};        
        setState(() {
          AddEditMode==2?isNotHaveImage =  false: isNotHaveImage =  ${smallModelName}ToAddFromUpload.datatoUpload != null ? false : true;
        });        
        """ : """
        """}
    

    
    if (_key.currentState!.validate()
    
     ${hasUpload == true ? """
          && !isNotHaveImage
        """ : """
        """}
     ) {
   
      _key.currentState!.save();

      if (AddEditMode == 1) {
       

        setState(() {
          beginSave=true;
        });

        ${hasUpload == true ? """
        task = FireBaseAPI.UploadFile('\$appProfileFiles/\${${smallModelName}ToAddFromUpload.${fieldUpload}}', ${smallModelName}ToAddFromUpload.datatoUpload);
        setState(() {});
        if (task != null) {
          final snapshot = await task!.whenComplete(() => null);
          final urldownload = await snapshot.ref.getDownloadURL(); 
          ${smallModelName}FormData.${fieldUpload} = urldownload; 
        }
        """ : """
        """}
     
        
        $getZefyrJsonEncode
        
        await basicInfoFun.AddNewDataToDB(${modelName}.staticNameCollection(),${smallModelName}FormData.toJson());
        setState(() {
          beginSave=false;
        });
         
        provider.setView${modelName}AddEdit(0,new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));


      }else{
        setState(() {
          beginSave=true;
        });
        print('beginEdit');
        $getZefyrJsonEncode
        await basicInfoFun.UpdateDBColDocDat(${modelName}.staticNameCollection(),${smallModelName}FormData .id,${smallModelName}FormData .toJsonWithOutImage());

        setState(() {
          beginSave=false;
        });
        //toJsonWithOutImage
        provider.setView${modelName}AddEdit(0,new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));

      }
    }

  }



 
}

String ChkSelectItemID(List<String> lldO,String? IDITem) {

  if(IDITem==null || IDITem.isEmpty) return 'select';


  // String rtid ='select';
  bool itshere=false;
  lldO.forEach((elementId) {
    if(elementId==IDITem)
      {
        itshere=true;
      }
  });

  if(itshere==true) return IDITem;


  return 'select';

}






class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '\$id \$name';
  }

  CompoModel(this.id, this.name);
}

class TypeAheadModel {
  String id;
  String name;
  @override
  String toString() {
    return '\$id \$name';
  }

  TypeAheadModel(this.id, this.name);
}


class PhotoItem {
  final String image;
  final String name;
  final String type;
  PhotoItem(this.image, this.name, this.type);

}


  ${funBuildInpotToolOutClass(cart, modelName, smallModelName)}

  """;
  }

  String commentField(ManageGenerateMod_Provider cart) {
    String rt = """
  """;

    cart.ListgenerateMod.forEach((element) {
      rt += element.TypeValue.toString() + '  ' + element.NameVal.toString();
    });

    return rt;
  }

  String funBuildInpotTool(ManageGenerateMod_Provider cart, String modelName, String smallModelName) {
    String rt = """
    
    """;

    cart.ListgenerateMod.forEach((element) {
      if (element.ForEnter == true) {


        switch (element.TypeValVaildation) {
          case 'ShortPlainText':
            {
              rt += ShortPlainTextToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'LongPlainText':
            {
              rt += LongPlainTextToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'RichTextTool':
            {
              rt += RichTextToolWithValidate(
                  cart, element, modelName, smallModelName);

              break;
            }
          case 'EmailTool':
            {
              rt += EmailToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'PasswordTool':
            {
              rt += PasswordToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'MobTool':
            {
              rt +=
                  MobToolWithValidate(cart, element, modelName, smallModelName);
              break;
            }
          case 'URLTool':
            {
              rt +=
                  URLToolWithValidate(cart, element, modelName, smallModelName);
              break;
            }
          case 'intNumberTool':
            {
              rt += intNumberToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'doubleNumberTool':
            {
              rt += doubleNumberToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'MoneyNumberTool':
            {
              rt += MoneyNumberToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'GeoPointTool':
            {
              rt += GeoPointToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'DateTool':
            {
              rt += DateToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'TimeTool':
            {
              rt += TimeToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'DateTimeTool':
            {
              rt += DateTimeToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'SwitchTool':
            {
              rt += SwitchToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'CheckBoxTool':
            {
              rt += CheckBoxToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'CompoBoxLocal':
            {
              rt += CompoBoxLocalWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'CompoBoxDataBase':
            {
              rt += CompoBoxDataBaseWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'TypeAheadWithImage':
            {
              rt += TypeAheadWithImageWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
        //TypeAheadFromModel
          case 'TypeAheadFromModel':
            {
              rt += TypeAheadFromModelWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
        ///TypeAheadWithImageWithValidate
          case 'CheckBoxGroupTool':
            {
              rt += CheckBoxGroupToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'MultiChoiceTool':
            {
              rt += MultiChoiceToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'LinerScaleCheckBox':
            {
              rt += LinerScaleCheckBoxWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
          case 'LinerScaleMultiChoice':
            {
              rt += LinerScaleMultiChoiceWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }
        // case 'AttachesTool':
        //   {
        //     rt += AttachesToolWithValidate(
        //         cart, element, modelName, smallModelName);
        //     break;
        //   }

          default:
            {
              rt += """ """;
            }
        }
        // rt+= toolWithvalidate( cart, element ,  modelName, smallModelName);
      }
    });

    return rt;
  }
  String funBuildInpotToolOutClass(ManageGenerateMod_Provider cart, String modelName, String smallModelName) {
    String rt = """
    
    """;

    cart.ListgenerateMod.forEach((element) {
      if (element.ForEnter == true) {


        switch (element.TypeValVaildation) {


          case 'AttachesTool':
            {
              rt += AttachesToolWithValidate(
                  cart, element, modelName, smallModelName);
              break;
            }

          default:
            {
              rt += """ """;
            }
        }
        // rt+= toolWithvalidate( cart, element ,  modelName, smallModelName);
      }
    });

    return rt;
  }

  String TypeAheadWithImageWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
      TextEditingController _typeAhead${generateMod.NameVal}Controller = new TextEditingController();
      bool loadF = false;
     final List<PhotoItem> _Mitems = [];
       Future getAssestPAth() async {
    setState(() {
      loadF = true;
    });
    final manifestJson =
    await DefaultAssetBundle.of(context).loadString('AssetManifest.json');
    final images = json
        .decode(manifestJson)
        .values; //.where((String key) => key.startsWith('assets/isosystemlogo'));

    json.decode(manifestJson).keys.forEach((elementK) {
      String typeImage = elementK.toString().split('.')[1];
      String nameImage = elementK
          .toString()
          .split('/')[elementK.toString().split('/').length - 1];

      final photoItem = new PhotoItem(elementK, nameImage, typeImage);
      if (checkFile(typeImage)) _Mitems.add(photoItem);
    });
    setState(() {
      loadF = false;
    });
  }
    
    
    
Widget get _build${generateMod.NameVal}Field{
  return    TypeAheadFormField(
    textFieldConfiguration: TextFieldConfiguration(
        controller: this._typeAhead${generateMod.NameVal}Controller,
        decoration: InputDecoration(
            labelText: '${generateMod.NameVal}'
        )
    ),
    suggestionsCallback: (pattern) {
      return getSuggestions(pattern);
    },
    itemBuilder: (context, PhotoItem suggestion) {
      return
          ListTile(
            leading: Container(
                height: 60,
                width: 60,
                child: Image.network(suggestion.image, fit: BoxFit.cover,)),
            title: Text(suggestion.name),
          ); 
    },
    transitionBuilder: (context, suggestionsBox, controller) {
      return suggestionsBox;
    },

    onSuggestionSelected: (PhotoItem suggestion) {
      this._typeAhead${generateMod.NameVal}Controller.text = suggestion.name;
      ${smallModelName}FormData.${generateMod.NameVal} =suggestion.image;
    },
    validator: (value) {
      if (value==null || value.isEmpty) {
        return 'Please select a App Image';
      }
    },
    onSaved: (value) => this._typeAhead${generateMod.NameVal}Controller.text= value.toString(),
      errorBuilder: ( context,  error) =>
          Text(
              '\$error',
              style: TextStyle(
                  color: Theme.of(context).errorColor
              )
          )
  );
}

    List<PhotoItem> getSuggestions(String query) {
      List<PhotoItem> matches = <PhotoItem>[];
      if(loadF==false){
        matches.addAll(_Mitems);

        matches.retainWhere((s) => s.name.toLowerCase().contains(query.toLowerCase()));

      }

    return matches;
  }
  
   bool checkFile(String typeImage) {
    bool f = false;
    switch (typeImage.toLowerCase()) {
      case 'jpg':
        {
          f = true;
          break;
        }
      case 'jpeg':
        {
          f = true;
          break;
        }
      case 'gif':
        {
          f = true;
          break;
        }
      case 'svg':
        {
          f = true;
          break;
        }
      case 'png':
        {
          f = true;
          break;
        }

      default:
        f = false;
    }

    return f;
  }

        """;

    return rt;
  }
  String TypeAheadFromModelWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  bool loadFtypeAhead${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} = false;
  List<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}>? ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox};
  Future getData${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon()async {


    print('getData${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}ItemDropDwon');

    final DBProvider = Provider.of<dataBaseProvider>(context,listen: false);

    print('DBProvider');

    ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} = await DBProvider.get${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}ServiceFutureList();

  

  }
  List<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}> getSuggestions${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}(String query) {
    List<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}> matches = <${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}>[];
    if(loadFtypeAhead${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}==false){
      matches.addAll(ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!);

      matches.retainWhere((s) => s.${generateMod.nameOfFieldOFParentToShowInCompoBox}.toString().toLowerCase().contains(query.toLowerCase()));

    }

    return matches;
  }

  TextEditingController _typeAhead${generateMod.NameVal}Controller = new TextEditingController();
  
  
   bool Ahead${generateMod.NameVal}F = false;
  Widget get _build${generateMod.NameVal}Field {
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
              child: Text(   ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',   AppLocalizations.of(context)!.localeName.toString()) +   "*  : ",  style: TextStyle(fontWeight: FontWeight.bold),  ),



            ),
            ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} != null &&
                    ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.length > 0
                ? Ahead${generateMod.NameVal}F == false
                    ?
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child:
                Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                          border: Border.all(width: 0.5,color: Colors.grey)
                      ),
                      height: 45,
                      child:


                      ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.indexWhere(
                              (element) =>
                          element.id.toString() ==
                              _typeAhead${generateMod.NameVal}Controller.text
                                  .toString()) >=
                          0
                          ? ListTile(
                        leading: Container(
                            height: 50,
                            width: 50,
                            child: Image.network(
                              ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!
                                  .firstWhere((element) =>
                              element.id.toString() ==
                                  _typeAhead${generateMod.NameVal}Controller
                                      .text
                                      .toString())
                                  .ImageEmp
                                  .toString(),
                              fit: BoxFit.cover,
                            )),
                        title: Text(
                          ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!
                              .firstWhere((element) =>
                          element.id.toString() ==
                              _typeAhead${generateMod.NameVal}Controller
                                  .text
                                  .toString())
                              .${generateMod.nameOfFieldOFParentToShowInCompoBox}
                              .toString(),
                        ),
                      )
                          : ListTile(  leading: Container(
                          height: 50,
                          width: 50,
                          child: Image.asset(
                            'assets/webimg/avatarprofile/icons8-user-not-found-30.png',
                            fit: BoxFit.cover,
                          )),  title: Text('No Data'),  )

                      ,
                    ))
                )
                ,
                SizedBox(width:32,child: Padding(padding: EdgeInsets.only(right: 0),child: IconButton(icon: Icon(Icons.edit),onPressed: (){setState(() { Ahead${generateMod.NameVal}F=!Ahead${generateMod.NameVal}F;});},),))
              ],)
                    :
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child:
                       Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          height: 80,
                          child:
                                TypeAheadFormField(
                                    textFieldConfiguration: TextFieldConfiguration(
                                        controller:
                                            this._typeAhead${generateMod.NameVal}Controller,
                                        // decoration: InputDecoration(
                                        //     labelText: '${generateMod.NameVal}'
                                        // )
                                        style: DefaultTextStyle.of(context)
                                            .style
                                            .copyWith(fontStyle: FontStyle.italic),
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: Colors.blueGrey.shade50),
                                            borderRadius: BorderRadius.circular(9),
                                          ),
                                        )),
                                    suggestionsCallback: (pattern) {
                                      return getSuggestions${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}(
                                          pattern);
                                    },
                                    itemBuilder:
                                        (context, ${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} suggestion) {
                                      return ListTile(
                                        leading: Container(
                                            height: 60,
                                            width: 60,
                                            child: Image.network(
                                              suggestion.ImageEmp.toString(),
                                              fit: BoxFit.cover,
                                            )),
                                        title: Text(suggestion.${generateMod.nameOfFieldOFParentToShowInCompoBox}.toString()),
                                      );
                                    },
                                    transitionBuilder:
                                        (context, suggestionsBox, controller) {
                                      return suggestionsBox == null
                                          ? Text(
                                              'hi',
                                            )
                                          : suggestionsBox;
                                    },
                                    onSuggestionSelected:
                                        (${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} suggestion) {
                                      this._typeAhead${generateMod.NameVal}Controller.text =
                                          suggestion.${generateMod.nameOfFieldOFParentToShowInCompoBox}.toString();
                                      ${smallModelName}FormData.${generateMod.NameVal} =
                                          suggestion.id;
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please select a App Image';
                                      }
                                    },
                                    onSaved: (value) => this
                                        ._typeAhead${generateMod.NameVal}Controller
                                        .text = value.toString(),
                                    errorBuilder: (context, error) => Text('\$error',
                                        style: TextStyle(
                                            color: Theme.of(context).errorColor))),



                        ))
    )
    ,
    SizedBox(width:32,child: Padding(padding: EdgeInsets.only(right: 0),child: IconButton(icon: Icon(Icons.close),onPressed: (){setState(() { Ahead${generateMod.NameVal}F=!Ahead${generateMod.NameVal}F;});},),))
    ],)
                : Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Container(
                      height: 80,
                      child: TextFormField(
                        initialValue: 'No One',

                        // autovalidateMode: AutovalidateMode.always,
                        // TODO 4: Change to a TextFormField
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.blueGrey.shade50,
                          labelStyle: TextStyle(fontSize: 12),
                          contentPadding: EdgeInsets.only(left: 9),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.blueGrey.shade50),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: Colors.blueGrey.shade50),
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                        // TODO 9: Add autofocus
                        // autofocus: true,
                        // TODO 10: Add a focusNode
                        // focusNode: _nameFocusNode,
                      ),
                    ))
          ],
        ));
  }

        """;

    return rt;
  }

  String ShortPlainTextToolWithValidate(ManageGenerateMod_Provider cart,GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
  
    
     return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* :",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                        ${smallModelName}FormData.${generateMod.NameVal}.toString(),
                 

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                         onSaved: (String? val) => ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                         validator: _validate${generateMod.NameVal},
                         keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  //?
  String LongPlainTextToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
 
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:   ${smallModelName}FormData.${generateMod.NameVal}.toString(),
                 

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                      onSaved: (String? val) =>   ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                       keyboardType: TextInputType.multiline,
                       maxLines: 3,
                      validator: _validate${generateMod.NameVal}, 
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  //?
  String RichTextToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  NotusDocument _load${generateMod.NameVal}Document(String content){
    if(content.isEmpty) {
      return NotusDocument.fromJson(jsonDecode(''));
    }
    else{
      return NotusDocument.fromJson(jsonDecode(content));
    }
  }
  ZefyrController _Zefyr${generateMod.NameVal}controller= new ZefyrController();
  Widget get _build${generateMod.NameVal}Field {
    return SizedBox(
      height: 200,
      width: OrganizationWidthCartAddIn4xx - (defaultPadding * 2),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 8.0,
                spreadRadius: 0.0,
                offset:
                    const Offset(2.0, 2.0), // shadow direction: bottom right
              )
            ],
          ),
          child: Column(
            children: [
               Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20))
                ),
                child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                     ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                          " : ",  
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  ZefyrToolbar.basic(
                      controller: _Zefyr${generateMod.NameVal}controller,
                      hideCodeBlock: true,
                      hideQuote: true,
                      hideBoldButton: false,
                      hideItalicButton: true,
                      hideUnderLineButton: true,
                      hideStrikeThrough: true,
                      hideHeadingStyle: true,
                      hideListNumbers: false,
                      hideListBullets: true,
                      hideLink: true,
                      hideHorizontalRule: true),
                ],
              ),
              ),
              Divider(height: 10,thickness: 1,),
              Expanded(
                child: ZefyrEditor(
                  controller: _Zefyr${generateMod.NameVal}controller,
                ),
              ),
            ],
          ),
        ),
      ),
    );


  }
    """;

    return rt;
  }

  String EmailToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
 
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(   ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString()) +  "* : ", style: TextStyle(fontWeight: FontWeight.bold),  )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue: ${smallModelName}FormData.${generateMod.NameVal}.toString(), 
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                       onSaved: (String? val) =>
                      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                      validator: _validate${generateMod.NameVal},
                      keyboardType: TextInputType.emailAddress,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? emil) { 
    // Add the following line to set focus to the email field
     
    RegExp regex = RegExp(r'^(([^<>()[\\]\\\.,;:\\s@\\"]+(\\.[^<>()[\\]\\\.,;:\\s@\\"]+)*)|(\\".+\\"))@((\\[[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\])|(([a-zA-Z\\-0-9]+\\.)+[a-zA-Z]{2,}))\$');
    // // Add the following line to set focus to the email field
    // if (email!.isEmpty || !regex.hasMatch(email));
    // 2
    if (emil!.isEmpty)
      return 'املئ الحقل';
    else if (!regex.hasMatch(emil))
      return "That doesn't look like an email address";
    else
      // 4
      return null;
  } 
    """;

    return rt;
  }

  String PasswordToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
  
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                        ${smallModelName}FormData.${generateMod.NameVal}.toString(),
              

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                       onSaved: (String? val) =>
                      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                      validator: _validate${generateMod.NameVal},
                      keyboardType: TextInputType.visiblePassword,
                      obscureText:true,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String?  pass1) { 
    RegExp hasUpper = RegExp(r'[A-Z]');
    RegExp hasLower = RegExp(r'[a-z]');
    RegExp hasDigit = RegExp(r'\\d');
    RegExp hasPunct = RegExp(r'[_!@#\\\$&*~-]');
    if(pass1 ==null)
      return null;

    if (!RegExp(r'.{8,}').hasMatch(pass1.toString()))
      return 'Passwords must have at least 8 characters';
    if (!hasUpper.hasMatch(pass1.toString()))
      return 'Passwords must have at least one uppercase character';
    if (!hasLower.hasMatch(pass1.toString()))
      return 'Passwords must have at least one lowercase character';
    if (!hasDigit.hasMatch(pass1.toString()))
      return 'Passwords must have at least one number';
    if (!hasPunct.hasMatch(pass1.toString()))
      return 'Passwords need at least one special character like !@#\\\$&*~-';
    return null;
  }
    """;

    return rt;
  }

  String MobToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:  ${smallModelName}FormData.${generateMod.NameVal}.toString(),
                   

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                 onSaved: (String? val) => ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                 validator: _validate${generateMod.NameVal},
                 keyboardType: TextInputType.phone,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? val) {
    RegExp regex = RegExp(
        r'(^(?:[+0]9)?[0-9]{10,12}\\\$)');
    // // Add the following line to set focus to the email field
    // if (email!.isEmpty || !regex.hasMatch(email));
    // 2
    if (val!.isEmpty)
      return 'املئ الحقل';
    else if (!regex.hasMatch(val))
      return "Please enter valid mobile number";
    else
      return null;
  }
    """;

    return rt;
  }

  String URLToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
     
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:  ${smallModelName}FormData.${generateMod.NameVal}.toString(),
                    

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) => ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                    validator: _validate${generateMod.NameVal},
                    keyboardType: TextInputType.url,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? val) {
    // Add the following line to set focus to the email field
    RegExp regex = RegExp(
        r'^(http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,5}(:[0-9]{1,5})?(\/.*)?\$');
    // // Add the following line to set focus to the email field
    // if (email!.isEmpty || !regex.hasMatch(email));
    // 2
    if (val!.isEmpty)
      return 'املئ الحقل';
    else if (!regex.hasMatch(val))
      return "That doesn't look like an website address";
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String intNumberToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
   
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:  ${smallModelName}FormData.${generateMod.NameVal}.toString(),  
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) =>  ${smallModelName}FormData.${generateMod.NameVal} = int.parse(val.toString()),
                    validator: _validate${generateMod.NameVal},
                    keyboardType: TextInputType.numberWithOptions(decimal: false,signed: false),
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? input) {
                
                final isDigitsOnly = int.tryParse(input.toString());
                return isDigitsOnly == null
                    ? 'Input needs to be digits only'
                    : null;
              
  }
    """;

    return rt;
  }

  String doubleNumberToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
      Widget get _build${generateMod.NameVal}Field {
  
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "* : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:   ${smallModelName}FormData.${generateMod.NameVal}.toString(), 
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                   onSaved: (String? val) => ${smallModelName}FormData.${generateMod.NameVal} = double.parse(val.toString()),
                   validator: _validate${generateMod.NameVal},
                   keyboardType: TextInputType.number, 
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? input) {
                
                
           
                    
               final isDigitsOnly = double.tryParse(input.toString());
                return isDigitsOnly == null
                    ? 'Input needs to be double number'
                    : null;
              
  }
    """;

    return rt;
  }

  String MoneyNumberToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
      Widget get _build${generateMod.NameVal}Field {
  
      return Container(
        width: 292,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                          AppLocalizations.of(context)!.localeName.toString()) +
                      "*",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child:
                SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                        ${smallModelName}FormData.${generateMod.NameVal}.toString(),
                    

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                   onSaved: (String? val) =>  ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
                  validator: _validate${generateMod.NameVal},
                   keyboardType: TextInputType.number,
                   
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? input) {
                
                
           
                    
               final isDigitsOnly = double.tryParse(input.toString());
                return isDigitsOnly == null
                    ? 'Input needs to be double number'
                    : null;
              
  }
    """;

    return rt;
  }

  String GeoPointToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
    Widget get _buildGeoPointField {

 return TextFormField(
      initialValue: '',
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText: 'any geo'),
      // TODO 5: Add onSaved and validator methods
      // onSaved: (String? val) => ${smallModelName}FormData.AppName = val.toString(),
      // validator: _validateName,
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );

  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String DateToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  TextEditingController _${generateMod.NameVal}Controller = TextEditingController();

  Future<Null> _${generateMod.NameVal}FSD(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate:  ${smallModelName}FormData.${generateMod.NameVal}!,
        initialDatePickerMode: DatePickerMode.day,
        firstDate: DateTime(2015),
        lastDate: DateTime(2101));
    if (picked != null)
      setState(() {
         ${smallModelName}FormData.${generateMod.NameVal} = picked;
        _${generateMod.NameVal}Controller.text = DateFormat.yMd().format( ${smallModelName}FormData.${generateMod.NameVal}!);
      });
  }
  Widget get _build${generateMod.NameVal}Field {
    return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
              child: Text(
                ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
                        AppLocalizations.of(context)!.localeName.toString()) +
                    "*  : ",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
                padding: const EdgeInsets.all(4),
                child: InkWell(
                  onTap: () {
                    _${generateMod.NameVal}FSD(context);
                  },
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.all(Radius.circular(12))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 6.0),
                            child: TextFormField(
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.left,
                              enabled: false,
                              controller: _${generateMod.NameVal}Controller,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 6.0),
                              child: Icon(Icons.date_range),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ));
  }
  // // Valid if we get a well-formed and non-empty email address
  // String? _validateDateApp(String? Name) {
  //   // Add the following line to set focus to the email field
  //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
  //   // 2
  //   if (Name!.isEmpty)
  //     return 'املئ الحقل';
  //   else
  //     // 4
  //     return null;
  // }
    """;

    return rt;
  }

  String TimeToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  late TimeOfDay ${generateMod.NameVal}TOD ;//= TimeOfDay(hour: 00, minute: 00);
  TextEditingController _${generateMod.NameVal}Controller = TextEditingController();

  Future<Null> _${generateMod.NameVal}FST(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: ${generateMod.NameVal}TOD,
    );
    if (picked != null)
      setState(() {
        ${generateMod.NameVal}TOD = picked;
         ${smallModelName}FormData.${generateMod.NameVal} = DateTime(2022,4,21,${generateMod.NameVal}TOD.hour, ${generateMod.NameVal}TOD.minute,0);
        _${generateMod.NameVal}Controller.text = formatDate(
            DateTime(2022,4,21, ${generateMod.NameVal}TOD.hour, ${generateMod.NameVal}TOD.minute),
            [hh, ':', nn, " ", am]).toString();
      });
  }
  
  
  Widget get _build${generateMod.NameVal}Field {
    return

      InkWell(
        onTap: () {
          _${generateMod.NameVal}FST(context);
        },
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.only(top: 30),
            width: 280,
            height: 80,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.grey[200]),
            child: TextFormField(
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
              // onSaved:(val){
              //
              //   _setTime=val.toString();
              //   print(_setTime);
              // },
              enabled: false,
              keyboardType: TextInputType.text,
              controller: _${generateMod.NameVal}Controller,
              decoration: InputDecoration(
                  disabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide.none),
                  // labelText: 'Time',
                  contentPadding: EdgeInsets.all(5)),
            ),
          ),
        ),
      );
  }

  // // Valid if we get a well-formed and non-empty email address
  // String? _validateTime(String? Name) {
  //   // Add the following line to set focus to the email field
  //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
  //   // 2
  //   if (Name!.isEmpty)
  //     return 'املئ الحقل';
  //   else
  //     // 4
  //     return null;
  // }
    """;

    return rt;
  }

  String DateTimeToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  late TimeOfDay ${generateMod.NameVal}TOD ;//= TimeOfDay(hour: 00, minute: 00);
  TextEditingController _${generateMod.NameVal}Controller = TextEditingController();

  Future<Null> _${generateMod.NameVal}FST(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: ${generateMod.NameVal}TOD,
    );
    if (picked != null)
      setState(() {
        ${generateMod.NameVal}TOD = picked;
         ${smallModelName}FormData.${generateMod.NameVal} = DateTime(2022,4,21,${generateMod.NameVal}TOD.hour, ${generateMod.NameVal}TOD.minute,0);
        _${generateMod.NameVal}Controller.text = formatDate(
            DateTime(2022,4,21, ${generateMod.NameVal}TOD.hour, ${generateMod.NameVal}TOD.minute),
            [hh, ':', nn, " ", am]).toString();
      });
  }
  
  
  Widget get _build${generateMod.NameVal}Field {
    return

      InkWell(
        onTap: () {
          _${generateMod.NameVal}FST(context);
        },
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.only(top: 30),
            width: 280,
            height: 80,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.grey[200]),
            child: TextFormField(
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
              // onSaved:(val){
              //
              //   _setTime=val.toString();
              //   print(_setTime);
              // },
              enabled: false,
              keyboardType: TextInputType.text,
              controller: _${generateMod.NameVal}Controller,
              decoration: InputDecoration(
                  disabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide.none),
                  // labelText: 'Time',
                  contentPadding: EdgeInsets.all(5)),
            ),
          ),
        ),
      );
  }

  // // Valid if we get a well-formed and non-empty email address
  // String? _validateTime(String? Name) {
  //   // Add the following line to set focus to the email field
  //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
  //   // 2
  //   if (Name!.isEmpty)
  //     return 'املئ الحقل';
  //   else
  //     // 4
  //     return null;
  // }
    """;

    return rt;
  }

  String SwitchToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return TextFormField(
      initialValue: ${smallModelName}FormData.${generateMod.NameVal},
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText:${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString())+"*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
      validator: _validate${generateMod.NameVal},
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String CheckBoxToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return Row(
      children: [
        Checkbox(
            checkColor: Colors.white,
            activeColor: Colors.red,
            visualDensity: VisualDensity.compact,
            value: ${smallModelName}FormData.${generateMod.NameVal},
            onChanged: (value) {
              setState(() {
                ${smallModelName}FormData.${generateMod.NameVal} = value;
                //state.didChange(value);
                print(${smallModelName}FormData.${generateMod.NameVal});
              });
            }),
        Text(
          ${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',
              AppLocalizations.of(context)!.localeName.toString()) +
              "*",
          softWrap: true,
        ),
      ],
    );
  }

  // // Valid if we get a well-formed and non-empty email address
  // String? _validate${generateMod.NameVal}(String? Name) {
  //   // Add the following line to set focus to the email field
  //   // if (Name!.isEmpty) _nameFocusNode.requestFocus();
  //   // 2
  //   if (Name!.isEmpty)
  //     return 'املئ الحقل';
  //   else
  //     // 4
  //     return null;
  // }
    """;

    return rt;
  }

   

  String CompoBoxLocalWithValidate(ManageGenerateMod_Provider cart,  GenerateMod generateMod, String modelName, String smallModelName){

    return"""
     List<CompoModel> ldd${generateMod.NameVal} =[];
  Widget get _build${generateMod.NameVal}Field { 
    List<String> LID =[];
    ldd${generateMod.NameVal}.forEach((element) {
      LID.add(element.id.toString());
    });
      return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),
        child: FormField<String>(
            // 1
            initialValue: ldd${generateMod.NameVal}
                .firstWhere((element) =>
                    element.id ==
                    ChkSelectItemID(
                        LID, ${smallModelName}FormData.${generateMod.NameVal}))
                .name,
            onSaved: (String? val) =>
                ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
            builder: (FormFieldState<String> state) {
              // 2
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 4.0, bottom: 4.0, left: 8),
                    child: Text(
                      ${smallModelName}FormData.getTransEnAr(
                          '${generateMod.NameVal}',
                          AppLocalizations.of(context)!
                              .localeName
                              .toString()) +
                          "*" +
                          " : ",style:   TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  Padding(
                      padding: const EdgeInsets.all( 4),
                      child: Container(
                        height:45,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            border:
                            Border.all(color: Colors.grey, width: 0.5),
                            borderRadius:
                            BorderRadius.all(Radius.circular(9))),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child:

                          DropdownButtonHideUnderline(
                        child: new DropdownButton<String>(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            dropdownColor: Colors.white, //<
                            focusColor: Colors.white,
                            hint: new Text(
                                ${smallModelName}FormData.getTransEnAr(
                                        '${generateMod.NameVal}',
                                        AppLocalizations.of(context)!
                                            .localeName
                                            .toString()) +
                                    "* ",style: new TextStyle(
              color: Colors.black, fontSize: 18)),
                            value: ${smallModelName}FormData
                                .${generateMod.NameVal}, //?? 'select',
                            isDense: true,
                            onChanged: (String? newValue) {
                              setState(() {
                                ${smallModelName}FormData.${generateMod.NameVal} =
                                    newValue.toString();
                              });
                              state.didChange(newValue.toString());
                            },
                            items: ldd${generateMod.NameVal}.map((CompoModel map) {
                              return new DropdownMenuItem<String>(
                                value: map.name,
                                child: map.name == 'select'
                                    ? Text(map.name.toString(),
                                        style: new TextStyle(
                                            color: Colors.grey, fontSize: 16))
                                    : Text(map.name.toString(),
                                        style: new TextStyle(
                                            color: Colors.black, fontSize: 18)),
                              );
                            }).toList()),
                      ),
                        )
                    ),
                  ),

                  if (state.isValid == false)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '\${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                        style: TextStyle(color: Colors.redAccent),
                      ),
                    )

                
                ],
              );
            },
            // 7
            validator: _validate${generateMod.NameVal}DropDown,
            ));
  }
  
  
   String? _validate${generateMod.NameVal}DropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;
  }
   
  String CompoBoxDataBaseWithValidate(ManageGenerateMod_Provider cart, GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
  Widget get _build${generateMod.NameVal}Field {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID =[];
    ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.forEach((element) {
      LID.add(element.id.toString());
    });
   return Container(
        width: 292,
        height: 120,
        decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.all(Radius.circular(20))),

        child: ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox} == null ||
                ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.isEmpty
            ? CircularProgressIndicator()
            : FormField<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}>(
                // 1
                initialValue: ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.firstWhere((element) =>
                    element.id ==
                    ChkSelectItemID(
                        LID, ${smallModelName}FormData.${generateMod.NameVal})),
                onSaved: (${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}? val) =>
                    ${smallModelName}FormData.${generateMod.NameVal} = val!.id,
                builder: (FormFieldState<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}> state) {
                  // 2
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 4.0, left: 8),
                        child: Text(
                          ${smallModelName}FormData.getTransEnAr(
                                  '${generateMod.NameVal}',
                                  AppLocalizations.of(context)!
                                      .localeName
                                      .toString()) +
                              "*" +
                              " : ",style:   TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),

                        Padding(
                          padding: const EdgeInsets.all( 4),
                          child: Container(
                            height:45,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.grey, width: 0.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(9))),
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child:
                              DropdownButtonHideUnderline(
                                child: new DropdownButton<${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}>(
                                  dropdownColor: Colors.white, //<
                                  focusColor: Colors.white,
                                  value: ldd${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}!.firstWhere(
                                      (element) =>
                                          element.id ==
                                          ChkSelectItemID(
                                              LID,
                                              ${smallModelName}FormData
                                                  .${generateMod.NameVal})),
                                  isDense: true,
                                  onChanged: (${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}? newValue)
                                  {
                                    setState(() {
                                      ${smallModelName}FormData
                                              .${generateMod.NameVal} =
                                          newValue!.id.toString();
                                    });
                                    state.didChange(newValue);
                                  },
                                  items: list${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}DropDownMenuItem,
                                ),
                              ),
                            ),
                          ),
                        ),

                      if (state.isValid == false)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '\${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        )
                    ],
                  );
                },
                // 7
                validator:_validate${generateMod.NameVal},
                ));
  }
  
  
    String? _validate${generateMod.NameVal}(${generateMod.nameOfModelToFetchFromDataBaseToCompoBox}? prod) {

    if(prod==null) return 'املئ الحقل null';

    if (prod.${generateMod.nameOfFieldOFParentToShowInCompoBox} == 'select')
      return 'املئ الحقل select';
    // else if (Name.isEmpty)
    //   return 'املئ الحقل';
    else
      // 4
      return null;
  }
  
  
  
    """;

    return rt;
  }

  String CheckBoxGroupToolWithValidate(ManageGenerateMod_Provider cart,    GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return TextFormField(
      initialValue: ${smallModelName}FormData.${generateMod.NameVal},
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText:${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString())+"*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
      validator: _validate${generateMod.NameVal},
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String MultiChoiceToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return TextFormField(
      initialValue: ${smallModelName}FormData.${generateMod.NameVal},
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText:${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString())+"*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
      validator: _validate${generateMod.NameVal},
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String LinerScaleCheckBoxWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return TextFormField(
      initialValue: ${smallModelName}FormData.${generateMod.NameVal},
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText:${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString())+"*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
      validator: _validate${generateMod.NameVal},
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }

  String LinerScaleMultiChoiceWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = """
     Widget get _build${generateMod.NameVal}Field {
    return TextFormField(
      initialValue: ${smallModelName}FormData.${generateMod.NameVal},
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText:${smallModelName}FormData.getTransEnAr('${generateMod.NameVal}',  AppLocalizations.of(context)!.localeName.toString())+"*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      ${smallModelName}FormData.${generateMod.NameVal} = val.toString(),
      validator: _validate${generateMod.NameVal},
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  // Valid if we get a well-formed and non-empty email address
  String? _validate${generateMod.NameVal}(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }
    """;

    return rt;
  }
  //UploadListUrlAttach${generateMod.NameVal}ProviderField
  // provider.delete${generateMod.NameVal}FromList(cart.${smallModelName}.${generateMod.NameVal}![i]);
  String AttachesToolWithValidate(ManageGenerateMod_Provider cart,
      GenerateMod generateMod, String modelName, String smallModelName) {
    String rt = 
    """
    class UploadListUrlAttach${generateMod.NameVal}ProviderField extends StatefulWidget {

  final String title;
  const UploadListUrlAttach${generateMod.NameVal}ProviderField({Key? key,required this.title}) : super(key: key);

  @override
  _UploadListUrlAttach${generateMod.NameVal}ProviderFieldState createState() =>
      _UploadListUrlAttach${generateMod.NameVal}ProviderFieldState();
}

class _UploadListUrlAttach${generateMod.NameVal}ProviderFieldState extends State<UploadListUrlAttach${generateMod.NameVal}ProviderField> {
  late DropzoneViewController controller1;
  String message1 = 'Drop something here';
  bool highlighted1 = false;
  final colorButton = Colors.green.shade300;
  bool viweEdit = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 400,
        width: OrganizationWidthCartAddIn4xx - (defaultPadding * 2),
        child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 8.0,
                      spreadRadius: 0.0,
                      offset: const Offset(
                          2.0, 2.0), // shadow direction: bottom right
                    )
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            height: 45,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8.0, horizontal: 16),
                              child: Padding(
                                padding: const EdgeInsets.only(top:4.0),
                                child: Text(
                                  widget.title,   style: TextStyle( fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SizedBox(
                              height: 45,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16),
                                child:
                                Stack(
                                  children: [
                                    buildZone1(context),
                                    Center(child: Icon(Icons.cloud_upload),)
                                  ],
                                ),

                              ),
                            ),
                          ),

                          SizedBox(
                            height: 45,
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16),
                                child:
                                task != null
                                    ? buildUploadStatus(task!)
                                    : ElevatedButton.icon(
                                  onPressed: () async {
                                    final events = await controller1.pickFiles(multiple: false);
                                    if (events.isEmpty) return;
                                    accessFile(events.first);
                                  },
                                  label: Text('Upload'),
                                  icon: Icon(
                                    Icons.search,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: colorButton,
                                    textStyle: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                    ),
                                  ),
                                )


                            ),
                          ),
                        ],
                      ),
                      Divider(height: 10,thickness: 1,),
                      Expanded(
                          child:
                          Consumer<GeneralProvider_provider>(
                              builder: (context, cart, child) {
                                return

                                  ListView.builder(
                                    itemCount: cart.${smallModelName}.${generateMod.NameVal}!.length,
                                    itemBuilder: (context, i) {

                                      // print(cart.${smallModelName}.${generateMod.NameVal}![i].toString());//cart.${smallModelName}.${generateMod.NameVal}![i].toString()
                                      // getNameFileFromFirebasePath(cart.${smallModelName}.${generateMod.NameVal}![i].toString());
                                      return
                                        Column(
                                          children: [
                                            ListTile(
                                              // trailing:Text('),
                                              leading: ClipOval(
                                                  child:
                                                  // Image.asset(
                                                  //   getTypeFileFromFirebasePath(cart.${smallModelName}.${generateMod.NameVal}![i].toString()),
                                                  //   width: 48,
                                                  //   height: 48,
                                                  //   fit: BoxFit.cover,
                                                  // ),
                                                  FadeInImage.assetNetwork(
                                                      placeholder: 'assets/loader.gif',
                                                      imageErrorBuilder: (context, error, stackTrace) => Image.asset(
                                                          'assets/webimg/avatarprofile/icons8-user-not-found-30.png',
                                                          height: 48,
                                                          width: 48),
                                                      image: cart.${smallModelName}.${generateMod.NameVal}![i].toString(),
                                                      height: 48,
                                                      width: 48)
                                              ),
                                              title: InkWell(
                                                  onTap:(){
                                                    _launchInWebViewWithJavaScript(cart.${smallModelName}.${generateMod.NameVal}![i]);
                                                  },
                                                  child: Text(getNameFileFromFirebasePath(cart.${smallModelName}.${generateMod.NameVal}![i].toString()),style: TextStyle(color:Colors.blue),overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
                                              // subtitle:
                                              // Text('Jhon Willem Dav    At : 28/05/2022 10:45 AM'),
                                              trailing: IconButton(onPressed: (){
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return AlertDialog(
                                                      title: Text('Alert Dialog'),
                                                      content: Text("Are You Sure Want To Delete File..?"),
                                                      actions: <Widget>[


                                                          ElevatedButton(
                  style: Styles.styleBtn,
                                                          child: Text("نعم"),
                                                          onPressed: () {
                                                            //Put your code here which you want to execute on No button click.
                                                            final provider =  Provider.of<GeneralProvider_provider>(context, listen: false);
                                                            provider.delete${generateMod.NameVal}FromList(cart.${smallModelName}.${generateMod.NameVal}![i]);
                                                            Navigator.of(context).pop();
                                                          },
                                                        ),

                                                          ElevatedButton(
                  style: Styles.styleBtn,
                                                          child: Text("الغاء"),
                                                          onPressed: () {
                                                            //Put your code here which you want to execute on Cancel button click.
                                                            Navigator.of(context).pop();
                                                          },
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );

                                              },
                                                icon: Icon(Icons.delete),),
                                            ),
                                            Divider(
                                              height: 8,
                                              thickness: 1,
                                              color: Colors.grey,
                                              indent: 15,
                                              endIndent: 15,
                                            ),
                                          ],
                                        );

                                    },
                                  );


                              })

                        // ListView(   children:  lWListV(),  ),
                      ),
                      // SizedBox(height: 40,child: buildZone1(context),)
                    ],
                  ),
                ))));

  }
//   this._AssessmentOfEmployeeModel.${generateMod.NameVal}  lWListV
  List<Widget> lWListV(List<dynamic> ld){
    List<Widget> LW=[];

    ld.forEach((element) {
      LW.add(
          Column(
            children: [
              ListTile(
                // trailing:Text('),
                leading: ClipOval(
                  child: Image.network(
                    'assets/webimg/ecxpng/pedefe.jpg',
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text('himsv.pdf'),
                subtitle: Text(
                    'Jhon Willem Dav  At : 28/05/2022 10:45 AM'),
                trailing: Icon(Icons.delete),
              ),
              Divider(
                height: 8,
                thickness: 1,
                color: Colors.grey,
                indent: 15,
                endIndent: 15,
              ),
            ],
          )
      );
    });
    return LW;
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
  bool checkFile(String typeImage) {
    bool f = false;
    switch (typeImage.toLowerCase()) {
      case 'pdf':
        {
          f = true;
          break;
        }
      case 'jpg':
        {
          f = true;
          break;
        }
      case 'jpeg':
        {
          f = true;
          break;
        }
      case 'gif':
        {
          f = true;
          break;
        }
      case 'svg':
        {
          f = true;
          break;
        }
      case 'png':
        {
          f = true;
          break;
        }
      case 'doc':
        {
          f = true;
          break;
        }
      case 'docx':
        {
          f = true;
          break;
        }

      case 'xls':
        {
          f = true;
          break;
        }
      case 'xlsx':
        {
          f = true;
          break;
        }

      case 'ppt':
        {
          f = true;
          break;
        }
      case 'pptx':
        {
          f = true;
          break;
        }

      case 'mp4':
        {
          f = true;
          break;
        }
      case 'mov':
        {
          f = true;
          break;
        }

      case 'gif':
        {
          f = true;
          break;
        }
      case 'jpg':
        {
          f = true;
          break;
        }

      case 'png':
        {
          f = true;
          break;
        }

      case 'tif':
        {
          f = true;
          break;
        }

      case 'bmp':
        {
          f = true;
          break;
        }
      case 'rtf':
        {
          f = true;
          break;
        }

      case 'mpeg':
        {
          f = true;
          break;
        }
      case 'jpg':
        {
          f = true;
          break;
        }

      case 'mpg':
        {
          f = true;
          break;
        }
      case 'wmv':
        {
          f = true;
          break;
        }

      case 'mp3':
        {
          f = true;
          break;
        }
      case 'mp4':
        {
          f = true;
          break;
        }

      case 'aiff':
        {
          f = true;
          break;
        }
      case 'wav':
        {
          f = true;
          break;
        }

      case 'wma':
        {
          f = true;
          break;
        }

      default:
        f = false;
    }

    return f;
  }


  Future<void> _launchInWebViewWithJavaScript(String url) async {
    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: true,
        forceWebView: true,
        enableJavaScript: true,
      );
    } else {
      throw 'Could not launch \$url';
    }
  }

  Future<void> _makePhoneCall(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch \$url';
    }
  }

  String  getTypeFileFromFirebasePath(String urlFirebase) {

    int start = urlFirebase.toLowerCase().indexOf("?")-6;
    int end = start + 7;
    String typeImageTrash = urlFirebase.toLowerCase().substring(start,end);
    print('typeImageTrash');
    print(typeImageTrash);

    start = typeImageTrash.toLowerCase().indexOf(".")+1;
    end = typeImageTrash.toLowerCase().indexOf("?");
    String typeImage = typeImageTrash.toLowerCase().substring(start,end);
    print('typeImage');
    print(typeImage);

    String f = '';
    switch (typeImage.toLowerCase())
    {
      case 'pdf':
        {
          f = 'assets/webimg/ecxpng/pedefe.jpg';
          break;
        }
      case 'jpg':
        {
          f = 'assets/webimg/ecxpng/jepege.jpeg';
          break;
        }
      case 'jpeg':
        {
          f = 'assets/webimg/ecxpng/jepege.jpeg';
          break;
        }
      case 'mpeg':
        {
          f = 'assets/webimg/ecxpng/jepege.jpeg';
          break;
        }


      case 'mpg':
        {
          f = 'assets/webimg/ecxpng/jepege.jpeg';
          break;
        }

      case 'gif':
        {
          f = 'assets/webimg/ecxpng/gifextensionlogo.png';
          break;
        }
      case 'svg':
        {
          f = 'assets/webimg/ecxpng/svgextensionlogo.jpeg';
          break;
        }
      case 'png':
        {
          f = 'assets/webimg/ecxpng/penege.png';
          break;
        }
      case 'doc':
        {
          f = 'assets/webimg/ecxpng/wereoede.jpeg';
          break;
        }
      case 'docx':
        {
          f = 'assets/webimg/ecxpng/wereoede.jpeg';
          break;
        }

      case 'xls':
        {
          f = 'assets/webimg/ecxpng/eexecele.jpeg';
          break;
        }
      case 'xlsx':
        {
          f = 'assets/webimg/ecxpng/eexecele.jpeg';
          break;
        }

      case 'ppt':
        {
          f = 'assets/webimg/ecxpng/powerpoint.png';
          break;
        }
      case 'pptx':
        {
          f = 'assets/webimg/ecxpng/powerpoint.png';
          break;
        }




      case 'mp4':
        {
          f = 'assets/webimg/ecxpng/mp4eer.png';
          break;
        }
      case 'mov':
        {
          f = 'assets/webimg/ecxpng/moverer.png';
          break;
        }
      case 'wmv':
        {
          f = 'assets/webimg/ecxpng/wmveyey.png';
          break;
        }




      case 'tif':
        {
          f = 'assets/webimg/ecxpng/tifeee.jpeg';
          break;
        }

      case 'bmp':
        {
          f = 'assets/webimg/ecxpng/bmperer.png';
          break;
        }
      case 'rtf':
        {
          f = 'assets/webimg/ecxpng/rtfxc.png';
          break;
        }




      case 'mp3':
        {
          f = 'assets/webimg/ecxpng/mp3eew.png';
          break;
        }


      case 'aiff':
        {
          f = 'assets/webimg/ecxpng/aiffeet.png';
          break;
        }
      case 'wav':
        {
          f = 'assets/webimg/ecxpng/waveew.png';
          break;
        }

      case 'wma':
        {
          f = 'assets/webimg/ecxpng/wmaeew.png';
          break;
        }

      default:
        f = 'assets/webimg/ecxpng/nonfile.png';
    }

    return f;
  }
  String  getNameFileFromFirebasePath(String urlFirebase) {

    int start = urlFirebase.toLowerCase().indexOf("?")-20;
    int end = urlFirebase.toLowerCase().indexOf("?");
    String typeImageTrash = urlFirebase.toLowerCase().substring(start,end);
    print('typeImageTrash');
    print(typeImageTrash);






    return typeImageTrash;
  }


  Future accessFile(dynamic event) async {
    var Filename = await controller1.getFilename(event);
    var FileMIME = await controller1.getFileMIME(event);
    var FileSize = await controller1.getFileSize(event);

    var FileData = await controller1.getFileData(event);
    var custom_length_id = nanoid(10);

    var fileType = FileMIME.split('/')[0];
    print('file type \${fileType}');
    print('File Size \${FileSize}');

    if (checkFile(fileType.trim())) return null;

    final provider =
    Provider.of<GeneralProvider_provider>(context, listen: false);
    task = FireBaseAPI.UploadFile(
        '\$appProfileFiles/\${custom_length_id + Filename}', FileData);
    setState(() {});
    if (task != null) {
      final snapshot = await task!.whenComplete(() => null);
      final urldownload = await snapshot.ref.getDownloadURL();

      provider.put${generateMod.NameVal}FromList(urldownload);

      setState(() {
        task = null;
      });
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
          style: TextStyle(fontSize: 16, color: Colors.black),
        );
      } else {
        return Text(
          '0%',
          style: TextStyle(fontSize: 16, color: Colors.black),
        );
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

    return rt;
  }



}
