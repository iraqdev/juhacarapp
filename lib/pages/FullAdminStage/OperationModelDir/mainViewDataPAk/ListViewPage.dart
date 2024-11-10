import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/SettingOperationModel.dart';




class ListViewDataSettingOperationModelPage extends StatefulWidget {
  const ListViewDataSettingOperationModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataSettingOperationModelPageState createState() => _ListViewDataSettingOperationModelPageState();
}

class _ListViewDataSettingOperationModelPageState extends State<ListViewDataSettingOperationModelPage> {

  List<SettingOperationModel> lSettingOperationModel =[];

  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

    getDataFuture();

  }
  bool beginLoad=false;
  getDataFuture() async {

print(' getDataFuture()');
    beginLoad=true;
    try{
      final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
      List<SettingOperationModel>? lSettingOperationModeltmp =  await dataBaseProvider().getSettingOperationModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
            0,
           200,
          '',
          null) ;
      //lSettingOperationModel = (await dataBaseProvider().getSettingOperationModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingOperationModel>();
if(lSettingOperationModeltmp!=null){

  lSettingOperationModel = lSettingOperationModeltmp;
  print(lSettingOperationModel.length);
  lSettingOperationModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
  providerAddEditBufferProvider.setMax_SettingOperationModel( lSettingOperationModel.last.Index!+1 );

} else{
        lSettingOperationModel=[];
        providerAddEditBufferProvider.setMax_SettingOperationModel(1);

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
    lSettingOperationModel=[];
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
          //   "All SettingOperationModel in App",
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

                    lSettingOperationModel.forEach((element) async {
                      await basicInfo.updateDocFun(SettingOperationModel.staticNameCollection(),element.id.toString(),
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
                  "العمليات الثلاثة الرئيسية",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child:
                ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.5,
                      vertical:
                      defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                    ),
                  ),
                  onPressed: () async {
                    // providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(0,new SettingOperationModel.fromMapID('', SettingOperationModel.staticToJsonID()));
                    // await new Future.delayed(new Duration(milliseconds: 500), ()
                    // {


                    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                    final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);

                    SettingOperationModel settingOperationModel= new SettingOperationModel.fromMapID('', SettingOperationModel.staticToJsonID());
                    settingOperationModel.Index = providerAddEditBufferProvider.Max_SettingOperationModel;
                    providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(1,settingOperationModel);




                    // });

                  },
                  icon: Icon(Icons.add),
                  label: Text("اضافة جديد"),
                ),
              ),
            ],
          ),
          SizedBox(height: defaultPadding),
          beginLoad==false?
          lSettingOperationModel.length>0    ?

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
                  label: Expanded(child:Text("Title OperationType",textAlign: TextAlign.center,)),
                ),

                DataColumn(
                  label: Expanded(child:Text("OperationType Descrption",textAlign: TextAlign.center,)),
                ),


                DataColumn(
                  label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                ),

              ],
              rows: List.generate(
                lSettingOperationModel.length,
                    (index) => allUserDataRow(lSettingOperationModel[index],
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
  DataRow allUserDataRow(  SettingOperationModel settingOperationModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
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
           // lSettingOperationModel[index].Index =lSettingOperationModel[index].Index! - 1;
          }else{
            lSettingOperationModel[index].Index =lSettingOperationModel[index].Index! - 1;
            lSettingOperationModel[index-1].Index =lSettingOperationModel[index].Index! + 1;
            lSettingOperationModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingOperationModel.staticNameCollection(),lSettingOperationModel[index].id.toString(),
            //     {'Index':lSettingOperationModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingOperationModel.staticNameCollection(),lSettingOperationModel[index-1].id.toString(),
            //     {'Index':lSettingOperationModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });
          }
        }, icon: Icon(Icons.arrow_upward_sharp))
        :
       SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
        ,
        Text(settingOperationModel.Index.toString(), overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false),
        beginSave==false?
        IconButton(onPressed: () async {
          if(index==(lSettingOperationModel.length-1)){
            // lSettingOperationModel[index].Index =lSettingOperationModel[index].Index! + 1;
          }else{
            lSettingOperationModel[index].Index =lSettingOperationModel[index].Index! + 1;
            lSettingOperationModel[index+1].Index =lSettingOperationModel[index].Index! - 1;
            lSettingOperationModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingOperationModel.staticNameCollection(),lSettingOperationModel[index].id.toString(),
            //     {'Index':lSettingOperationModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingOperationModel.staticNameCollection(),lSettingOperationModel[index+1].id.toString(),
            //     {'Index':lSettingOperationModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });

          }

        }, icon: Icon(Icons.arrow_downward_outlined))
            :
       SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),),

      ],),
    )



        ),
        DataCell(
            Text("${settingOperationModel.OperationType.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
       

        DataCell(
            Text("${settingOperationModel.OperationTypeAr.toString()}\n${settingOperationModel.OperationTypeEn.toString()}\n${settingOperationModel.OperationTypeKr.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),




        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(  0, new SettingOperationModel.fromMapID('', SettingOperationModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setViewSettingOperationModelAddEdit(2, settingOperationModel);
                });
              },
            ),
          ],
        )),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.settingOperationModel.isBusyForDelete == true && providerAddEditBufferProvider.settingOperationModel.id == settingOperationModel.id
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




                                MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                bool f = await basicInfo.deleteDocFun(SettingOperationModel.staticNameCollection(),settingOperationModel.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                if(f==true){

                                  // providerAddEditBufferProvider.deleteSettingOperationModel(settingOperationModel);
                                  // Future.delayed(Duration(milliseconds: 500),(){
                                    lSettingOperationModel.removeAt(index);
                                    providerAddEditBufferProvider.setMax_SettingOperationModel( lSettingOperationModel.last.Index!+1 );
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










