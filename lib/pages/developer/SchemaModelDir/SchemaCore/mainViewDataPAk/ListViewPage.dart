import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';




class ListViewDataSettingSchemaModelPage extends StatefulWidget {
  const ListViewDataSettingSchemaModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataSettingSchemaModelPageState createState() => _ListViewDataSettingSchemaModelPageState();
}

class _ListViewDataSettingSchemaModelPageState extends State<ListViewDataSettingSchemaModelPage> {

  
  List<SettingSchemaModel> lSettingSchemaModel =[];
  List<SettingOperationModel> lSettingOperationModel =[];
  List<SearchDynModel>? textExpr =  [];
  late MyUsersApp_Provider myUsersApp_Provider;
  String  token = '';
  late GSpecialLocalDataProvider GPD ;
  @override
  void initState() {
    super.initState();
    print(';initState');
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();
    final provider = Provider.of<GeneralProvider_provider>(context, listen: false);
    SettingCategoriesModelSelect = provider.settingCategoriesModel;
    if(SettingCategoriesModelSelect.Categories == null || SettingCategoriesModelSelect.Categories.toString().isEmpty==true){
      SettingCategoriesModelSelect.Categories ='select';
      SettingCategoriesModelSelect.CategoriesAr ='select';
    }

    GPD = Provider.of<GSpecialLocalDataProvider>(context,listen: false);
    lSettingCategoriesModelAll = GPD.ListSettingCategoriesModel.toList();
    lSettingDepartmentModel = GPD.ListSettingDepartmentModel.toList();
    SettingCategoriesModel pm = new  SettingCategoriesModel.fromMapID('select', SettingCategoriesModel.staticToJsonID());
    pm.Categories = 'select';
    pm.CategoriesAr = 'select';
    pm.DepartmentId = 'select';
    lSettingCategoriesModelAll.insert(0, pm);

    SettingDepartmentModel pmd = new  SettingDepartmentModel.fromMapID('select', SettingDepartmentModel.staticToJsonID());
    pmd.Department = 'select';
    pmd.DepartmentAr = 'select';

    lSettingDepartmentModel.insert(0, pmd);

    lSettingOperationModel = GPD.ListSettingOperationModel.toList();

    buildlistDropDownMenuItemSettingDepartmentModel();
    buildlistDropDownMenuItemSettingCategoriesModel();

  }
  bool beginLoad=false;

  Future getDataFuture() async {


      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    try {
      print('getDataMainTableModelDropDwon');
      setState(() {
        beginSave=true;
        lSettingSchemaModel.clear();
      });

      final mres = await dataBaseProvider().getSettingSchemaModelServiceFutureListDynSerch('\"Index\" ASC ', 0, 200, '', textExpr, token);
      print('mres["lu"]');
      print(mres);
      List<SettingSchemaModel>? lSettingSchemaModeltmp =   mres["lu"];

      if (lSettingSchemaModeltmp!.length>0) {

          lSettingSchemaModel = lSettingSchemaModeltmp;
          print(lSettingSchemaModel.length);
          lSettingSchemaModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
          providerAddEditBufferProvider.setMax_SettingSchemaModel( lSettingSchemaModel.last.Index!+1 );

          } else{
        lSettingSchemaModel=[];
        providerAddEditBufferProvider.setMax_SettingSchemaModel(1);

      }

      setState(() {
        beginSave=false;
      });
    }catch(exp){
      print(exp.toString());
      beginLoad=false;
      lSettingSchemaModel=[];
      providerAddEditBufferProvider.setMax_SettingSchemaModel(1);
      setState(() {

      });

      showSnackBar(
        context,
        'حصل خطاء في التحميل',
      );
    }
  }

  @override
  void dispose() {
    lSettingSchemaModel.clear();
    lSettingCategoriesModel.clear();
    lSettingDepartmentModel.clear();
    lSettingOperationModel.clear();
    print(GPD.ListSettingCategoriesModel.length);
    super.dispose();
  }


  FilterCagegury(){
    buildlistDropDownMenuItemSettingCategoriesModel();
  }
   MainLoad(){
    print('in main load');
     // textExpr!.clear();
     if(SettingCategoriesModelSelect.Categories.toString() !='select' && SettingCategoriesModelSelect.Categories.toString()!=''  && SettingCategoriesModelSelect.Categories.toString().isNotEmpty)
       {
         print('sel load');
         setState(() {
           SearchDynModel sdm =   addToTextExpr(
             nameF: SettingSchemaModel.CategurayIdFN(),
             typeF: 'string',
             haveRange: false,
             opr1: '=',
             valueF1: SettingCategoriesModelSelect.Categories.toString(),
             opr2: '',
             valueF2: '',
           );
           setState(() {
             textExpr!.removeWhere((element) => element.nameF == SettingSchemaModel.CategurayIdFN());
             textExpr!.add(sdm);
           });
           print(textExpr!.length);
           getDataFuture();
         });
       }else{
       print('sel pr');
     }

   }

  SettingCategoriesModel SettingCategoriesModelSelect = new  SettingCategoriesModel.fromMapID('select', SettingCategoriesModel.staticToJsonID());

  List<SettingCategoriesModel> lSettingCategoriesModelAll = [];
  List<SettingCategoriesModel> lSettingCategoriesModel = [];
  List<DropdownMenuItem<SettingCategoriesModel>>
  listDropDownMenuItemSettingCategoriesModel = [];
  buildlistDropDownMenuItemSettingCategoriesModel() {
    listDropDownMenuItemSettingCategoriesModel.clear();
    lSettingCategoriesModel.clear();
    lSettingCategoriesModel = lSettingCategoriesModelAll.where((element) => element.DepartmentId==SettingDepartmentModelSelect.Department).toList();

    if (lSettingCategoriesModel.isNotEmpty) {
      SettingCategoriesModel pm = new  SettingCategoriesModel.fromMapID('select', SettingCategoriesModel.staticToJsonID());
      pm.Categories = 'select';
      pm.CategoriesAr = 'select';
      pm.DepartmentId = 'select';
      lSettingCategoriesModel.insert(0, pm);
      lSettingCategoriesModel.forEach((element) {
        print(element.DepartmentId.toString() + " " +element.Categories.toString());
      });
      print('asdasd');
      print(SettingCategoriesModelSelect.Categories);
      lSettingCategoriesModel.forEach((element) {
        DropdownMenuItem<SettingCategoriesModel> fdpm =
        new DropdownMenuItem<SettingCategoriesModel>(
          value: element,
          child: element.Categories == 'select'
              ? Text(element.CategoriesAr.toString(),
              style: new TextStyle(color: Colors.grey, fontSize: 16))
              : Text(element.CategoriesAr.toString(),
              style: new TextStyle(color: Colors.black, fontSize: 18)),
        );

        listDropDownMenuItemSettingCategoriesModel.add(fdpm);
      });
      setState(() {});

    }
  }

  Widget get _buildCategoriesModelField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    lSettingCategoriesModel.forEach((element) {
      LID.add(element.Categories.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child:
            lSettingCategoriesModel.isEmpty
            ? CircularProgressIndicator()
            : FormField<SettingCategoriesModel>(
          // 1
          initialValue: lSettingCategoriesModel.firstWhere(
                  (element) =>
              element.Categories == ChkSelectItemID( LID, SettingCategoriesModelSelect.Categories!.trim().toString())),
          onSaved: (SettingCategoriesModel? val) =>
          SettingCategoriesModelSelect = val!,
          builder: (FormFieldState<SettingCategoriesModel> state) {
            // 2
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: SizedBox(
                    width: 100,
                    child: Text(
                      "Categories : ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      height: 45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: DropdownButtonHideUnderline(
                          child: new DropdownButton<
                              SettingCategoriesModel>(
                            dropdownColor: Colors.white, //<
                            focusColor: Colors.white,
                            value: lSettingCategoriesModel
                                .firstWhere((element) =>
                            element.Categories ==  ChkSelectItemID(  LID,   SettingCategoriesModelSelect.Categories)),
                            isDense: true,
                            onChanged:
                                (SettingCategoriesModel? newValue) {
                              print('select');
                              print(newValue!.Categories);
                              SettingCategoriesModelSelect =  newValue;

                              MainLoad();

                              state.didChange(newValue);
                            },
                            items:
                            listDropDownMenuItemSettingCategoriesModel,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )
              ],
            );
          },
          // 7
          // validator:_validateIdParentMasterProperty,
        ));
  }


  SettingDepartmentModel SettingDepartmentModelSelect = new  SettingDepartmentModel.fromMapID('select', SettingDepartmentModel.staticToJsonID());

  List<SettingDepartmentModel> lSettingDepartmentModel =[];
  List<DropdownMenuItem<SettingDepartmentModel>>
  listDropDownMenuItemSettingDepartmentModel = [];
  buildlistDropDownMenuItemSettingDepartmentModel() {
    listDropDownMenuItemSettingDepartmentModel.clear();
    if (lSettingDepartmentModel.isNotEmpty) {

      lSettingDepartmentModel.forEach((element) {
        DropdownMenuItem<SettingDepartmentModel> fdpm =
        new DropdownMenuItem<SettingDepartmentModel>(
          value: element,
          child: element.Department == 'select'
              ? Text(element.DepartmentAr.toString(),
              style: new TextStyle(color: Colors.grey, fontSize: 16))
              : Text(element.DepartmentAr.toString(),
              style: new TextStyle(color: Colors.black, fontSize: 18)),
        );

        listDropDownMenuItemSettingDepartmentModel.add(fdpm);
      });
      setState(() {});
      MainLoad();
    }
  }

  Widget get _buildIdDepartmentArField {
    // TODO 8: Wrap the Column with a FormField<bool>
    List<String> LID = [];
    lSettingDepartmentModel.forEach((element) {
      LID.add(element.Department.toString());
    });
    return Container(
        width: 370,
        height: 60,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20))),
        child:
        lSettingDepartmentModel.isEmpty
            ? CircularProgressIndicator()
            : FormField<SettingDepartmentModel>(
          // 1
          initialValue: lSettingDepartmentModel.firstWhere(
                  (element) =>
              element.Department == ChkSelectItemID( LID, SettingDepartmentModelSelect.Department)),
          onSaved: (SettingDepartmentModel? val) =>
          SettingDepartmentModelSelect = val!,
          builder: (FormFieldState<SettingDepartmentModel> state) {
            // 2
            return Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(
                      top: 4.0, bottom: 4.0, left: 8),
                  child: SizedBox(
                    width: 100,
                    child: Text(
                      "Department : ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Container(
                      height: 45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.grey, width: 0.5),
                          borderRadius:
                          BorderRadius.all(Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: DropdownButtonHideUnderline(
                          child: new DropdownButton<
                              SettingDepartmentModel>(
                            dropdownColor: Colors.white, //<
                            focusColor: Colors.white,
                            value: lSettingDepartmentModel
                                .firstWhere((element) =>
                            element.Department ==  ChkSelectItemID(  LID,   SettingDepartmentModelSelect.Department)),
                            isDense: true,
                            onChanged:
                                (SettingDepartmentModel? newValue) {
                              // print('select');
                              // print(newValue!.Department);
                              SettingDepartmentModelSelect =  newValue!;
                              print(SettingDepartmentModelSelect.Department);
                              FilterCagegury();

                              state.didChange(newValue);
                            },
                            items:
                            listDropDownMenuItemSettingDepartmentModel,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (state.isValid == false)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  )
              ],
            );
          },
          // 7
          // validator:_validateIdParentMasterProperty,
        ));
  }
  
  
  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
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
          //   "All SettingSchemaModel in App",
          //   style: Theme.of(context).textTheme.titleMedium,
          // ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical:
                      defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    beginSave=true;
                    setState(() {

                    });
                    print('beginEdit');

                    final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

                    lSettingSchemaModel.forEach((element) async {
                      await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),element.id.toString(),
                          {'Index':element.Index},myUsersApp_Provider.userApp.token.toString() ,context,2);

                    });


                    beginSave=false;
                    setState(() {

                    });

                  },
                  icon: Icon(Icons.save),
                  label: Text("حفظ"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "مخططات الفئات",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),

            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [

              Expanded(child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildIdDepartmentArField,
              )),
              Expanded(child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: _buildCategoriesModelField,
              )),
              SizedBox(
                width: 120,
                child:
                beginSave==true?
                SizedBox(width:50,child: Center(child: CircularProgressIndicator())):
                ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical:
                      defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {


                    if(SettingCategoriesModelSelect.Categories !='select'){

                      // final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                      // final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);
                      //
                      // SettingSchemaModel settingSchemaModel= new SettingSchemaModel.fromMapID('', SettingSchemaModel.staticToJsonID());
                      // settingSchemaModel.Index = providerAddEditBufferProvider.Max_SettingSchemaModel;
                      // providerAddEditBufferProvider.setViewSettingSchemaModelAddEdit(1,settingSchemaModel);
                      //
                      List<Map<String,dynamic>> listMapSettingSchemaModel =[];
                      lSettingOperationModel.forEach((Operation) {
                        print(Operation.OperationType.toString());
                        bool Nef=true;
                        lSettingSchemaModel.forEach((Schema) {
                          if(Operation.OperationType == Schema.OperationId){
                            Nef = false;
                          }
                        });
                        if(Nef==true){
                          SettingSchemaModel settingSchemaModel = new SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
                          settingSchemaModel.Index = Operation.Index;
                          settingSchemaModel.OperationId = Operation.OperationType;
                          settingSchemaModel.SchemaStatus= 'Hold';
                          settingSchemaModel.SchemaTitle =  Operation.OperationTypeAr.toString()+ " " + SettingCategoriesModelSelect.CategoriesAr.toString();
                          settingSchemaModel.CategurayId = SettingCategoriesModelSelect.Categories.toString();
                          settingSchemaModel.Roles ='core';
                          settingSchemaModel.SchemaDetails=[];
                          listMapSettingSchemaModel.add(settingSchemaModel.toJsonID());
                        }

                      });


                      if(listMapSettingSchemaModel.length>0){
                        try{
                          setState(() {
                            beginSave = true;
                          });
                          bool ssf = await basicInfo.addAnyDocMAnyFun(SettingSchemaModel.staticNameCollection(),listMapSettingSchemaModel,myUsersApp_Provider.userApp.token.toString(),context);
                          MainLoad();
                        }catch(exp){
                          print(exp.toString());
                        }

                      }


                    }



                  },
                  icon: Icon(Icons.add),
                  label: Text("Build"),
                ),
              ),],
          ),
          SizedBox(height: defaultPadding),
          beginLoad==false?
          lSettingSchemaModel.length>0    ?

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
              headingRowColor: WidgetStateColor.resolveWith(
                      (states) => Colors.blue),
              horizontalMargin: 10,
              dataRowHeight: 65,
              columnSpacing: defaultPadding,
              columns: [

                DataColumn(
                  label: Expanded(child:Text("Index",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Title Schema",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Title Categories",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Title Operation",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Build Schema",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Status",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("CopyFromUp",textAlign: TextAlign.center,)),
                ),
                // DataColumn(
                //   label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                // ),
                DataColumn(
                  label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                ),

              ],
              rows: List.generate(
                lSettingSchemaModel.length,
                    (index) => allUserDataRow(lSettingSchemaModel[index],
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


  bool beginSave=false;
  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
  DataRow allUserDataRow(  SettingSchemaModel settingSchemaModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
    bool actionDo = false;


    return DataRow(
      color: WidgetStateColor.resolveWith(
            (states) => index % 2 == 0 ? Colors.grey.shade300 : Colors.white,
      ),
      cells: [


        DataCell(
          SizedBox(
        width: 160,
      child: Row(children: [

        beginSave==false?
        IconButton(onPressed: () async {
          if(index==0){
           // lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! - 1;
          }else{
            lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! - 1;
            lSettingSchemaModel[index-1].Index =lSettingSchemaModel[index].Index! + 1;
            lSettingSchemaModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),lSettingSchemaModel[index].id.toString(),
            //     {'Index':lSettingSchemaModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),lSettingSchemaModel[index-1].id.toString(),
            //     {'Index':lSettingSchemaModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });
          }
        }, icon: Icon(Icons.arrow_upward_sharp))
        :
        SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
        ,
        Text(settingSchemaModel.Index.toString(), overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false),
        beginSave==false?
        IconButton(onPressed: () async {
          if(index==(lSettingSchemaModel.length-1)){
            // lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! + 1;
          }else{
            lSettingSchemaModel[index].Index =lSettingSchemaModel[index].Index! + 1;
            lSettingSchemaModel[index+1].Index =lSettingSchemaModel[index].Index! - 1;
            lSettingSchemaModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),lSettingSchemaModel[index].id.toString(),
            //     {'Index':lSettingSchemaModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),lSettingSchemaModel[index+1].id.toString(),
            //     {'Index':lSettingSchemaModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });

          }

        }, icon: Icon(Icons.arrow_downward_outlined))
            :
        SizedBox(width:50,child: Center(child: CircularProgressIndicator())),

      ],),
    )



        ),
        DataCell(
            Text("${settingSchemaModel.SchemaTitle.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
       

        DataCell(
            Text("${
                lSettingCategoriesModel.firstWhere((element) => element.Categories.toString()==settingSchemaModel.CategurayId.toString(),orElse: ()=>SettingCategoriesModel.fromMap(SettingCategoriesModel.staticToJsonID())).CategoriesAr.toString()
            }",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),
        DataCell(
            Text("${
            lSettingOperationModel.firstWhere((element) => element.OperationType.toString()==settingSchemaModel.OperationId.toString(),orElse: ()=>SettingOperationModel.fromMap(SettingOperationModel.staticToJsonID())).OperationTypeAr.toString()
            }",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),

        DataCell(
            InkWell(
              onTap:  () async {
            print('helo');

            providerAddEditBufferProvider.setViewSettingSchemaModelAddEdit(  0, new SettingSchemaModel.fromMapID('', SettingSchemaModel.staticToJsonID()));
            await new Future.delayed(new Duration(milliseconds: 500), () {
              //SettingCategoriesModelSelect
            providerAddEditBufferProvider.setViewSettingSchemaModelWithCategoriesAddEdit(2, settingSchemaModel,SettingCategoriesModelSelect);

            });
            },
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Text(settingSchemaModel.SchemaDetails!.length.toString(),style: TextStyle(color:  Colors.green,fontWeight: FontWeight.bold,fontSize: 16),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Text('[Build]',style: TextStyle(color:  Colors.green,fontWeight: FontWeight.bold,fontSize: 16),),
                    ),
                        Padding(
                          padding: const EdgeInsets.all(2.0),
                          child:Icon(Icons.edit,color: Colors.green,)

                        ),

                      ]),
            )
        ),


        DataCell(
            InkWell(
              onTap:  () async {
                print('helo');

                providerAddEditBufferProvider.setViewSettingSchemaModelAddEdit(  0, new SettingSchemaModel.fromMapID('', SettingSchemaModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {

                  if(index >0 &&   lSettingSchemaModel[index-1].SchemaDetails != null && lSettingSchemaModel[index-1].SchemaDetails!.isNotEmpty ){
                    settingSchemaModel.SchemaDetails = lSettingSchemaModel[index-1].SchemaDetails!.toList();
                    providerAddEditBufferProvider.setViewSettingSchemaModelAddEdit(2, settingSchemaModel);
                  }

                });
              },
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Text('Copy',style: TextStyle(color:  Colors.green,fontWeight: FontWeight.bold,fontSize: 16),),
                    ),
                    Padding(
                        padding: const EdgeInsets.all(2.0),
                        child:Icon(Icons.copy,color: Colors.green,)

                    ),

                  ]),
            )
        ),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text(settingSchemaModel.SchemaStatus.toString(),style: TextStyle(color:settingSchemaModel.SchemaStatus.toString()=='Hold'?Colors.red: Colors.green,fontWeight: FontWeight.bold,fontSize: 16),),
                ),
                providerAddEditBufferProvider.settingSchemaModel.isBusyForDelete == true && providerAddEditBufferProvider.settingSchemaModel.id == settingSchemaModel.id
                    ? SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
                    :
                IconButton(
                  icon: Icon(settingSchemaModel.SchemaStatus.toString()=='Hold'?Icons.upload:Icons.download),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: new Text("Alert!!"),
                          content: new Text(settingSchemaModel.SchemaStatus.toString()=='Hold'?"سيتم اطلاق الفئة، هل انت متاكد":"سيتم ايقاف الفئة"),
                          actions: <Widget>[
                        // settingSchemaModel.isBusyForDelete==false?
                                ElevatedButton(
                              style: Styles.styleBtn,
                              child: new Text("نعم"),
                              onPressed: () async {




                                if(settingSchemaModel.SchemaStatus.toString()=='Hold'){
                                  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                  settingSchemaModel.SchemaStatus='Ready';
                                  settingSchemaModel.isBusyForDelete=true;
                                  setState(() {});
                                  bool f = await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),settingSchemaModel.id.toString(),settingSchemaModel.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(), context);
                                  if(f==true){
                                    settingSchemaModel.isBusyForDelete=false;
                                    setState(() {});
                                  }else{
                                    showSnackBar(
                                      context,
                                      'Model select is empty',
                                    );
                                    settingSchemaModel.SchemaStatus='Hold';
                                    settingSchemaModel.isBusyForDelete=false;
                                    setState(() {});
                                  }
                                }else{
                                  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                  settingSchemaModel.SchemaStatus='Hold';
                                  settingSchemaModel.isBusyForDelete=true;
                                  setState(() {});
                                  bool f = await basicInfo.updateDocFun(SettingSchemaModel.staticNameCollection(),settingSchemaModel.id.toString(),settingSchemaModel.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(), context);
                                  if(f==true){
                                    settingSchemaModel.isBusyForDelete=false;
                                    setState(() {});
                                  }else{
                                    showSnackBar(
                                      context,
                                      'Model select is empty',
                                    );
                                    settingSchemaModel.SchemaStatus='Ready';
                                    settingSchemaModel.isBusyForDelete=false;
                                    setState(() {});
                                  }
                                }

                                Navigator.of(context).pop();



                              },
                            )
                        //     :
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child:SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),),
                        // )
                            ,
                                ElevatedButton(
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
        ),


        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.settingSchemaModel.isBusyForDelete == true && providerAddEditBufferProvider.settingSchemaModel.id == settingSchemaModel.id
                    ? SizedBox(width:50,child: Center(child: CircularProgressIndicator()))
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




                                MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                bool f = await basicInfo.deleteDocFun(SettingSchemaModel.staticNameCollection(),settingSchemaModel.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                if(f==true){

                                  // providerAddEditBufferProvider.deleteSettingSchemaModel(settingSchemaModel);
                                  // Future.delayed(Duration(milliseconds: 500),(){
                                  if(lSettingSchemaModel.length==1){
                                    lSettingSchemaModel.clear();
                                    providerAddEditBufferProvider.setMax_SettingSchemaModel(  1 );
                                  }else{
                                    lSettingSchemaModel.removeAt(index);
                                    providerAddEditBufferProvider.setMax_SettingSchemaModel( lSettingSchemaModel.last.Index!+1 );
                                  }

                                    setState(() {});

                                  // });
                                }else{
                                  showSnackBar(
                                    context,
                                    'Model select is empty',
                                  );
                                }
                                Navigator.of(context).pop();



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
        ),

      ],
    );
  }


}

String ChkSelectItemID(List<String> lldO, String? IDITem) {
  if (IDITem == null || IDITem.isEmpty) return 'select';

  // String rtid ='select';
  bool itshere = false;
  lldO.forEach((elementId) {
    if (elementId == IDITem) {
      itshere = true;
    }
  });

  if (itshere == true) return IDITem;

  return 'select';
}









