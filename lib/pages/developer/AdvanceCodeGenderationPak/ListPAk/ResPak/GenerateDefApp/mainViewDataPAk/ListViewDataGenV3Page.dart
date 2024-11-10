import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class groupObj{
int? LevelHierarchical=1;
String? groupName="";

String? ParentModelNameCap="";
String? ParentModelNameSma="";
String? ParentFieldToSearch="";
String? ParentPath="";

String? NameClass="";
String? SmallNameClass="";
String? NameVal="";
groupObj ([
  this.LevelHierarchical,
  this.groupName,
  this.ParentModelNameCap,
  this.ParentModelNameSma,
  this.ParentFieldToSearch,
  this.ParentPath,
  this.NameClass,
  this.SmallNameClass,
  this.NameVal
]);
}
class GenerateListViewDataV3Page extends StatelessWidget {
  const GenerateListViewDataV3Page({Key? key}) : super(key: key);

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
    String stageFilterHEader=""" """;
    String blockGetDataParent=""" """;
    String blockInitStateParent=""" """;
    String getDataFutureLine="""""";
    bool hasHier=false;

    List<groupObj> ListGroupObj=[];
    cart.ListgenerateMod.forEach((element) {
      if (element.forShow == true) {
        //import
        if (element.itParentForThisModel == true) {
          listImport +=
          """
${element.pathOfModelToFetchFromDataBaseToCompoBox}
 """;

          hasHier=true;

          ListGroupObj.add(new groupObj(
              element.LevelHierarchical,
              element.GroupHierarchical,
              element.nameOfModelToFetchFromDataBaseToCompoBox,
              element.nameOfModelToFetchFromDataBaseToCompoBox.toString().toUnderNameClass(),
              element.nameOfFieldOFParentToShowInCompoBox,
              element.pathOfModelToFetchFromDataBaseToCompoBox,
              modelName,
              smallModelName,
              element.NameVal
          ));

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

    if(hasHier==true){
      // ListGroupObj.add(new groupObj(
      //     element.LevelHierarchical,
      //     element.GroupHierarchical,
      //     element.nameOfModelToFetchFromDataBaseToCompoBox,
      //     element.nameOfModelToFetchFromDataBaseToCompoBox.toString().toUnderNameClass(),
      //     element.nameOfFieldOFParentToShowInCompoBox,
      //     element.pathOfModelToFetchFromDataBaseToCompoBox,
      //     modelName,
      //     smallModelName,
      //     element.NameVal
      // ));
      ListGroupObj.sort((a,b){ return b.LevelHierarchical!.compareTo(a.LevelHierarchical!);});

      
         
      ListGroupObj.forEach((elementGroupHier) {
        blockInitStateParent+="""getData${elementGroupHier.ParentModelNameCap}ItemDropDown();""";
      });
      
      
getDataFutureLine =
"""
l${ListGroupObj.last.NameClass} = (await dataBaseProvider().get${ListGroupObj.last.NameClass}ServiceFutureListByIdParent('${ListGroupObj.last.NameVal}', providerAddEditBufferProvider.${ListGroupObj.last.ParentModelNameSma}.id.toString()))!;

""";


      blockGetDataParent +=  """
            String getStringID(String? cimalineID) {

    if(cimalineID==null || cimalineID.isEmpty) return 'select';
    return cimalineID;
  }

            """;
for(int i=0;i<ListGroupObj.length;++i){
  if(i==0){
    blockGetDataParent +=
    """
   late ${ListGroupObj[i].ParentModelNameCap} ${ListGroupObj[i].ParentModelNameSma}FormData;
  List<${ListGroupObj[i].ParentModelNameCap}>? lp${ListGroupObj[i].ParentModelNameCap};
  Future getData${ListGroupObj[i].ParentModelNameCap}ItemDropDown()async {



    final DBProvider = Provider.of<dataBaseProvider>(context,listen: false);


    lp${ListGroupObj[i].ParentModelNameCap} = await DBProvider.get${ListGroupObj[i].ParentModelNameCap}ServiceFutureList();


    lp${ListGroupObj[i].ParentModelNameCap}!.sort((a,b)=> a.Index!.compareTo(b.Index!));


    if(lp${ListGroupObj[i].ParentModelNameCap}!=null &&  lp${ListGroupObj[i].ParentModelNameCap}!.isNotEmpty)
    {
      buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem();
    }



    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
    if(providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma}.${ListGroupObj[i].ParentFieldToSearch}!.isNotEmpty && providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma}.id.toString() != 'select') {
      this.${ListGroupObj[i].ParentModelNameSma}FormData  = providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma};

    }else{
      this.${ListGroupObj[i].ParentModelNameSma}FormData  = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());//provider.mainTableModel;
      // AddEditMode = provider.viewMainAddEdit;

      ${ListGroupObj[i].ParentModelNameSma}FormData.id = 'select';
      ${ListGroupObj[i].ParentModelNameSma}FormData.${ListGroupObj[i].ParentFieldToSearch} = 'select';
    }
  }
  List<DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}>> list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem = [];
  buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem(){
    list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem.clear();
    if(lp${ListGroupObj[i].ParentModelNameCap}!=null &&  lp${ListGroupObj[i].ParentModelNameCap}!.isNotEmpty)
    {
      ${ListGroupObj[i].ParentModelNameCap} pm = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());
      pm.id='select';
      pm.${ListGroupObj[i].ParentFieldToSearch} = 'select';
      lp${ListGroupObj[i].ParentModelNameCap}!.insert(0, pm);
      lp${ListGroupObj[i].ParentModelNameCap}!.forEach((element) {
        DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}> fdpm =  new DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}>(
          enabled: element.${ListGroupObj[i].ParentFieldToSearch}=='select'?false:true,
          value: element,
          child:
          element.${ListGroupObj[i].ParentFieldToSearch}=='select'?
          Text(element.${ListGroupObj[i].ParentFieldToSearch}.toString(),
              style: new TextStyle(color:Colors.grey,fontSize: 13))
              :
          Text(element.${ListGroupObj[i].ParentFieldToSearch}.toString(),
              style: new TextStyle(color:Colors.black,fontSize: 14))
        );

        list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem.add(fdpm);
      });
      setState(() {

      });
    }
  }
  Widget get _BUILDid${ListGroupObj[i].ParentModelNameCap} {
    // TODO 8: Wrap the Column with a FormField<bool>
    return
      Container(
          decoration: BoxDecoration(
              color: Colors.white
          ),
          padding: EdgeInsets.symmetric(
              vertical:defaultPadding/ 2
          ),
          child:  lp${ListGroupObj[i].ParentModelNameCap}==null || lp${ListGroupObj[i].ParentModelNameCap}!.isEmpty?
          CircularProgressIndicator():
          FormField<${ListGroupObj[i].ParentModelNameCap}>(
            // 1
            initialValue: lp${ListGroupObj[i].ParentModelNameCap}!.firstWhere((element) => element.id==getStringID(${ListGroupObj[i].ParentModelNameSma}FormData.id)) ,
            onSaved: (${ListGroupObj[i].ParentModelNameCap}? val) =>
            ${ListGroupObj[i].ParentModelNameSma}FormData.id = val!.id,
            builder: (FormFieldState<${ListGroupObj[i].ParentModelNameCap}> state) {
              // 2
              return Row(
                children: <Widget>[
                  Text(' ${ListGroupObj[i].ParentFieldToSearch} '),
                  Expanded(child: DropdownButtonHideUnderline(
                    child: new DropdownButton<${ListGroupObj[i].ParentModelNameCap}>(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      dropdownColor: Colors.white, //<
                      focusColor: Colors.white,
                      hint: new Text(" ${ListGroupObj[i].ParentFieldToSearch} "),
                      value:  lp${ListGroupObj[i].ParentModelNameCap}!.firstWhere((element) => element.id==  getStringID(${ListGroupObj[i].ParentModelNameSma}FormData.id)) ,
                      isDense: true,
                      onChanged: (${ListGroupObj[i].ParentModelNameCap}? newValue) {
                        setState(() {
                          ${ListGroupObj[i].ParentModelNameSma}FormData = newValue!;
                          final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
                          provider.set${ListGroupObj[i].ParentModelNameCap}(${ListGroupObj[i].ParentModelNameSma}FormData);
                          ${
         i==(ListGroupObj.length-1)?
         'getDataFuture();'
         :
        'getData${ListGroupObj[i+1].ParentModelNameCap}ItemDropDown();'

                            }
                          
                        });

                        state.didChange(newValue);
                      },
                      items: list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem,
                    ),
                  )
                  ),
                  if (state.isValid == false)
                    Text(
                      '\${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    )

                ],
              );
            },
          )
      )

    ;
  }

  """;
  //}else if(i>0 && i==(ListGroupObj.length-1)){

  }
  else{
    blockGetDataParent +=
    """
     late ${ListGroupObj[i].ParentModelNameCap} ${ListGroupObj[i].ParentModelNameSma}FormData;
  List<${ListGroupObj[i].ParentModelNameCap}>? lp${ListGroupObj[i].ParentModelNameCap};
  Future getData${ListGroupObj[i].ParentModelNameCap}ItemDropDown()async {


    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
    print('DBProvider');

    lp${ListGroupObj[i].ParentModelNameCap}=[];
    try{
      lp${ListGroupObj[i].ParentModelNameCap} = (await dataBaseProvider().get${ListGroupObj[i].ParentModelNameCap}ServiceFutureListByIdParent('${ListGroupObj[i-1].NameVal}', provider.${ListGroupObj[i-1].ParentModelNameSma}.id.toString()))!;
      if(lp${ListGroupObj[i].ParentModelNameCap}!.length>0) {
        lp${ListGroupObj[i].ParentModelNameCap}!.sort((a, b) => a.Index!.compareTo(b.Index!));
      }

      //
      if(lp${ListGroupObj[i].ParentModelNameCap}!=null &&  lp${ListGroupObj[i].ParentModelNameCap}!.isNotEmpty)
      {
        ${ListGroupObj[i].ParentModelNameCap} pm = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());
        pm.id='select';
        pm.${ListGroupObj[i].ParentFieldToSearch} = 'select';

        setState(() {
          lp${ListGroupObj[i].ParentModelNameCap}!.insert(0, pm);
        });

        buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem();
      }else{
        ${ListGroupObj[i].ParentModelNameCap} pm = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());
        pm.id='select';
        pm.${ListGroupObj[i].ParentFieldToSearch} = 'select';

        setState(() {
          lp${ListGroupObj[i].ParentModelNameCap}!.add(pm);
        });

        buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem();
      }
    }catch(exp){
      ${ListGroupObj[i].ParentModelNameCap} pm = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());
      pm.id='select';
      pm.${ListGroupObj[i].ParentFieldToSearch} = 'select';

      setState(() {
        lp${ListGroupObj[i].ParentModelNameCap}!.add(pm);
      });

      buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem();
    }

    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
    if(providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma}.${ListGroupObj[i].ParentFieldToSearch}!.isNotEmpty && providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma}.id.toString() != 'select') {
      this.${ListGroupObj[i].ParentModelNameSma}FormData  = providerAddEditBufferProvider.${ListGroupObj[i].ParentModelNameSma};

    }else{
      this.${ListGroupObj[i].ParentModelNameSma}FormData  = new ${ListGroupObj[i].ParentModelNameCap}.fromMapID('select', ${ListGroupObj[i].ParentModelNameCap}.staticToJsonID());//provider.mainTableModel;

      ${ListGroupObj[i].ParentModelNameSma}FormData.id = 'select';
      ${ListGroupObj[i].ParentModelNameSma}FormData.${ListGroupObj[i].ParentFieldToSearch} = 'select';
    }
  }
  List<DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}>> list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem = [];
  buildlist${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem(){
    list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem.clear();
    if(lp${ListGroupObj[i].ParentModelNameCap}!=null &&  lp${ListGroupObj[i].ParentModelNameCap}!.isNotEmpty)
    {

      lp${ListGroupObj[i].ParentModelNameCap}!.forEach((element) {
        DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}> fdpm =  new DropdownMenuItem<${ListGroupObj[i].ParentModelNameCap}>(
          enabled: element.${ListGroupObj[i].ParentFieldToSearch}=='select'?false:true,
          value: element,
          child:
          element.${ListGroupObj[i].ParentFieldToSearch}=='select'?
          Text(element.${ListGroupObj[i].ParentFieldToSearch}.toString(),
              style: new TextStyle(color:Colors.grey,fontSize: 13))
              :
          Text(element.${ListGroupObj[i].ParentFieldToSearch}.toString(),
              style: new TextStyle(color:Colors.black,fontSize: 14))
        );

        list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem.add(fdpm);
      });
      setState(() {

      });
    }
  }
  Widget get _BUILDid${ListGroupObj[i].ParentModelNameCap} {
    // TODO 8: Wrap the Column with a FormField<bool>
    return
      Container(
          decoration: BoxDecoration(
              color: Colors.white
          ),
          padding: EdgeInsets.symmetric(
              vertical:defaultPadding/ 2
          ),
          child:  lp${ListGroupObj[i].ParentModelNameCap}==null || lp${ListGroupObj[i].ParentModelNameCap}!.isEmpty?
          CircularProgressIndicator():
          FormField<${ListGroupObj[i].ParentModelNameCap}>(
            // 1
            initialValue: lp${ListGroupObj[i].ParentModelNameCap}!.firstWhere((element) => element.id==getStringID(${ListGroupObj[i].ParentModelNameSma}FormData.id)) ,
            onSaved: (${ListGroupObj[i].ParentModelNameCap}? val) =>
            ${ListGroupObj[i].ParentModelNameSma}FormData.id = val!.id,
            builder: (FormFieldState<${ListGroupObj[i].ParentModelNameCap}> state) {
              // 2
              return Row(
                children: <Widget>[
                  Text(' Main Category : '),
                  Expanded(child: DropdownButtonHideUnderline(
                    child: new DropdownButton<${ListGroupObj[i].ParentModelNameCap}>(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      dropdownColor: Colors.white, //<
                      focusColor: Colors.white,
                      hint: new Text(" Main Category : "),
                      value:  lp${ListGroupObj[i].ParentModelNameCap}!.firstWhere((element) => element.id==  getStringID(${ListGroupObj[i].ParentModelNameSma}FormData.id)) ,
                      isDense: true,
                      onChanged: (${ListGroupObj[i].ParentModelNameCap}? newValue) {
                        setState(() {
                          ${ListGroupObj[i].ParentModelNameSma}FormData = newValue!;
                          // reloadProertyOfTable( ${ListGroupObj[i].ParentModelNameCap}FormData);
                          final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
                          provider.set${ListGroupObj[i].ParentModelNameCap}(${ListGroupObj[i].ParentModelNameSma}FormData);
                          
                           
                          
                          ${
        i==(ListGroupObj.length-1)?
        'getDataFuture();'
            :
        'getData${ListGroupObj[i+1].ParentModelNameCap}ItemDropDown();'
    }
                        
                        });

                        state.didChange(newValue);
                      },
                      items: list${ListGroupObj[i].ParentModelNameCap}DropDownMenuItem,
                    ),
                  )
                  ),
                  if (state.isValid == false)
                    Text(
                      '\${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    )

                   

                ],
              );
            },
          )
      )

    ;
  }

    """;
  }
  
}


String paddingFiltter=
"""
""";
      String conditionFiltter=
      """
      """;
      String assestFiltter=
      """
      """;
      int ifilter=0;
      ListGroupObj.forEach((elementGroupHier) {
        paddingFiltter+=
         """
                                Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: SizedBox(
                                    width: 300,
                                    child: _BUILDid${elementGroupHier.ParentModelNameCap}),
                                ),
          """;
        if(ifilter==0){
          conditionFiltter+=
              """
                               providerAddEditBufferProviderAddedtit.${elementGroupHier.ParentModelNameSma}.id.toString() != 'select'
                            && providerAddEditBufferProviderAddedtit.${elementGroupHier.ParentModelNameSma}.id.toString().isNotEmpty
              """;
        }else{
          conditionFiltter+=
          """
                            && providerAddEditBufferProviderAddedtit.${elementGroupHier.ParentModelNameSma}.id.toString() != 'select'
                            && providerAddEditBufferProviderAddedtit.${elementGroupHier.ParentModelNameSma}.id.toString().isNotEmpty
              """;
        }
        ifilter++;
        assestFiltter+="""
          ${smallModelName}.${elementGroupHier.NameVal} =  providerAddEditBufferProviderAddedtit.${elementGroupHier.ParentModelNameSma}.id;                    
        """;
        
      });

      stageFilterHEader+=
      """
      Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "All $modelName",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),

                Row(
                  children: [
                   
                    $paddingFiltter
                    ElevatedButton.icon(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: defaultPadding * 1.5,
                          vertical:
                          defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                        ),
                      ),
                      onPressed: () async {
                       
                        final providerAddEditBufferProviderAddedtit =
                        Provider.of<GeneralProvider_provider>(context, listen: false);
                        if(
                            $conditionFiltter
                          ) {
                          ${modelName} ${smallModelName} = new ${modelName}.fromMapID(  '', ${modelName}.staticToJsonID());
                        
                          $assestFiltter
                          ${smallModelName}.Index = providerAddEditBufferProviderAddedtit.Max_${modelName};

                          providerAddEditBufferProviderAddedtit.setView${modelName}AddEdit(1, ${smallModelName});


                        }


                        // });

                      },
                      icon: Icon(Icons.add),
                      label: Text("اضافة جديد"),
                    ),
                  ],
                ),
              ],
            ),
          ),

      """;
      
      
    }
    return """ 
import 'package:juhacar/constants.dart';
import 'package:juhacar/responsive.dart';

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
    $blockInitStateParent
    getDataFuture();

  }
  bool beginLoad=false;
  getDataFuture() async {


    beginLoad=true;
    try{
      final providerAddEditBufferProvider =
      Provider.of<GeneralProvider_provider>(context, listen: false);
      ${
    hasHier==true?
        '$getDataFutureLine':
        'l${modelName} = (await dataBaseProvider().get${modelName}ServiceFutureList())!.cast<${modelName}>();'
    }
      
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
  
  $blockGetDataParent
  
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
          $stageFilterHEader
          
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
