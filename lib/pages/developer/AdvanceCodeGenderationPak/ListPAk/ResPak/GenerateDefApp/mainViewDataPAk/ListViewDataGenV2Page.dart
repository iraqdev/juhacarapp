import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class GenerateListViewDataV2Page extends StatelessWidget {
  const GenerateListViewDataV2Page({Key? key}) : super(key: key);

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

  String StrExm(ManageGenerateMod_Provider cart, String modelName) {
    String smallModelName = modelName.toUnderNameClass();

    bool hasUpload = false;
    String fieldLogo = "";
    cart.ListgenerateMod.forEach((element) {
      if (element.ForUpload == true) {
        hasUpload = true;
        fieldLogo = element.NameVal.toString();
      }
    });

    // List<String>
    String listImport = """
                        
                         """;
    String listHeaderListViewShow = """
                                    """;
    String listCellDataRowShow = """ 
                                """;

    String FunControlRichTextDeclare = """ 
                                """;
    String setControlRichTextInit=
    """""";
    cart.ListgenerateMod.forEach((element) {
      if (element.forShow == true) {
        //import
        if (element.itParentForThisModel == true) {
          listImport +=
          """
${element.pathOfModelToFetchFromDataBaseToCompoBox}
 """;
        }

        //header row
        listHeaderListViewShow += """
                                  DataColumn(
                                              label: Expanded(child:Text("${element.forShowEnglish}",textAlign: TextAlign.center,)),
                                            ),
                                 """;

        //Data Row
        if (element.ForUpload == true) {
          listCellDataRowShow += """
                                      DataCell(
        FadeInImage.assetNetwork(
            placeholder: 'assets/loader.gif',
            imageErrorBuilder: (context, error, stackTrace) => Image.asset(
                'assets/webimg/avatarprofile/icons8-user-not-found-30.png',
                height: 65,
                width: 65),
            image: ${smallModelName}.${element.NameVal}.toString(),
            height: 65,
            width: 65),
      ),
   
 
                                """;
        } else if (element.itParentForThisModel == true) {
          // if(){
          //
          // }
          // if(){
          //
          // }
          // if(){
          //
          // }
          listCellDataRowShow += """
           
              DataCell(
   ${smallModelName}.${element.NameVal}!.isNotEmpty
   ?
   FutureBuilder<${element.nameOfModelToFetchFromDataBaseToCompoBox}\?>(
       future: dataBaseProvider().get${element.nameOfModelToFetchFromDataBaseToCompoBox}ServiceFutureOnceByHisID(${smallModelName}.${element.NameVal}.toString()),
       builder: (BuildContext context, AsyncSnapshot<${element.nameOfModelToFetchFromDataBaseToCompoBox}\?> snapshot) {
         return snapshot.hasData == true
             ?Text(snapshot.data!.${element.nameOfFieldOFParentToShowInCompoBox}.toString(),overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)
             :Image.asset('assets/loader.gif');
       })
   :
   Text('-',  overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)
   ),
   
                                """;
        } else if(element.TypeValVaildation=="TypeAheadWithImage"){

      //     listCellDataRowShow += """
      //                       DataCell(
      //
      // Container(
      //     height: 60,
      //     width: 60,
      //     child: Image.network(${smallModelName}.${element.NameVal}.toString(), fit: BoxFit.cover,)),
      // ),
      //                         """;
          listCellDataRowShow += """
                                      DataCell(
        FadeInImage.assetNetwork(
            placeholder: 'assets/loader.gif',
            imageErrorBuilder: (context, error, stackTrace) => Image.asset(
                'assets/warning.png',
                height: 65,
                width: 65),
            image: ${smallModelName}.${element.NameVal}.toString(),
            height: 65,
            width: 65),
      ),
   
 
                                """;

        }
        else if(element.TypeValVaildation=="RichTextTool"){


          listCellDataRowShow += """
          DataCell(
      ${smallModelName}.${element.NameVal.toString()}!.isNotEmpty?
      ZefyrEditor(
        controller: _Zefyr${element.NameVal.toString()}controller,
      )
          :
      Text('',
          overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)
  )
      ,
                              """;

          listImport+="""
                       import 'package:zefyrka/zefyrka.dart'; 
                      """;
          FunControlRichTextDeclare+=
          """
         NotusDocument _load${element.NameVal}Document(String content){
                        if(content.isEmpty) {
                          return NotusDocument.fromJson(jsonDecode(''));
                        }
                        else{
                          return NotusDocument.fromJson(jsonDecode(content));
                        }
                      }
              ZefyrController _Zefyr${element.NameVal}controller= new ZefyrController();
          """;



          setControlRichTextInit+=
          """
             if(${smallModelName}.${element.NameVal}!.isNotEmpty){
          NotusDocument document${element.NameVal} =_load${element.NameVal}Document( ${smallModelName}.${element.NameVal}.toString());
           _Zefyr${element.NameVal}controller= ZefyrController(document${element.NameVal}); 
           }
         """;

        }

        else{
          listCellDataRowShow += """
                                 DataCell(
                                Text(${smallModelName}.${element.NameVal.toString()}.toString(),
                                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
                              """;
        }
      }
    });

    return """ 
import 'package:juhacar/constants.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert'; import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/${modelName}.dart';
$listImport

 
class ListViewData${modelName}Page extends StatefulWidget {
  const ListViewData${modelName}Page({Key? key}) : super(key: key);

  @override
  _ListViewData${modelName}PageState createState() => _ListViewData${modelName}PageState();
}

class _ListViewData${modelName}PageState extends State<ListViewData${modelName}Page> {
 
  List<${modelName}> l${modelName} =[];
  @override
  void initState() {
    super.initState();
    getDataFuture();

  }
  bool beginLoad=false;
  getDataFuture() async {


    beginLoad=true;
    try{
      final providerAddEditBufferProvider =
      Provider.of<GeneralProvider_provider>(context, listen: false);

      l${modelName} = (await dataBaseProvider().get${modelName}ServiceFutureList())!.cast<${modelName}>();

      if(l${modelName}.length>0){
        l${modelName}.sort((a,b)=> a.Index!.compareTo(b.Index!));
        providerAddEditBufferProvider.setMax_${modelName}( l${modelName}.last.Index!+1 );

      }else{
        providerAddEditBufferProvider.setMax_${modelName}(1);

      }
      
      beginLoad=false;
      setState(() {

      });
    }catch(exp){
      beginLoad=false;
      setState(() {

      });
    }




  }
  @override
  void dispose() {
    l${modelName}=[];
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final providerAddEditBufferProvider =
    Provider.of<GeneralProvider_provider>(context, listen: false);
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   "All ${modelName} in App",
          //   style: Theme.of(context).textTheme.titleMedium,
          // ),

          beginLoad==false?
          l${modelName}.length>0    ?

                      SizedBox(
                  width: double.infinity,
                  child: DataTable(
                    border:
                    TableBorder.all(
                        color: Colors.black,
                        width: 1,
                        style: BorderStyle.solid,
                        borderRadius:BorderRadius.all(Radius.circular(20))
                    ),


                    headingTextStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: 18),
                    headingRowHeight: 65,
                    headingRowColor: MaterialStateColor.resolveWith(
                            (states) => Colors.blue),
                    horizontalMargin: 10,
                    dataRowHeight: 65,
                    columnSpacing: defaultPadding,
                    columns: [
                           
                           $listHeaderListViewShow

                             DataColumn(
                        label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                      ),
                      DataColumn(
                        label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                      ),
                          ],
                            rows: List.generate(
                      l${modelName}.length,
                          (index) => allUserDataRow(l${modelName}[index],
                          providerAddEditBufferProvider, context,index),
                    ),
                        ),
                      )
                     :
                Text('NoData')
                    : CircularProgressIndicator()
        ],
      ),
    );
  }
  
  
  
DataRow allUserDataRow(  ${modelName} ${smallModelName},GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
  bool actionDo = false;
          $FunControlRichTextDeclare
          $setControlRichTextInit
  return DataRow(
    color: MaterialStateColor.resolveWith(
          (states) => index % 2 == 0 ? Colors.grey.shade300 : Colors.white,
    ),
    cells: [


      $listCellDataRowShow 
    
    
      
        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setView${modelName}AddEdit(  0, new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setView${modelName}AddEdit(2, ${smallModelName});
                });
              },
            ),
          ],
        )),
    DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.${smallModelName}.isBusyForDelete == true && providerAddEditBufferProvider.${smallModelName}.id == ${smallModelName}.id
                ?SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
                : IconButton(
          icon: Icon(Icons.delete),
          onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: new Text("Alert!!"),
                      content: new Text("هل انت متاكد"),
                      actions: <Widget>[
                        new   ElevatedButton(
                  style: Styles.styleBtn,
                          child: new Text("نعم"),
                          onPressed: () async {
                            Navigator.of(context).pop();
                            // providerAddEditBufferProvider.deleteFileCloudFun(${smallModelName});
                            providerAddEditBufferProvider.delete${modelName}(${smallModelName});
                            Future.delayed(Duration(milliseconds: 500),(){
                              l${modelName}.removeAt(index);
                              setState(() {});
                            });
                          },
                        ),
                        new   ElevatedButton(
                  style: Styles.styleBtn,
                          child: new Text("الغاء"),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ],
                    );
                  },
                );
          },
        ),
              ],
            )
        )
    ],
  );
}


}

 





 


  """;
  }
}
