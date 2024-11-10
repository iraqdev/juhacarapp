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

import 'package:juhacar/model/juhacarModels/SettingActivitiesModel.dart';




class ListViewDataSettingActivitiesModelPage extends StatefulWidget {
  const ListViewDataSettingActivitiesModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataSettingActivitiesModelPageState createState() => _ListViewDataSettingActivitiesModelPageState();
}

class _ListViewDataSettingActivitiesModelPageState extends State<ListViewDataSettingActivitiesModelPage> {

  List<SettingActivitiesModel> lSettingActivitiesModel =[];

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
      List<SettingActivitiesModel>? lSettingActivitiesModeltmp =  await dataBaseProvider().getSettingActivitiesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
            0,
           200,
          '',
          null) ;
      //lSettingActivitiesModel = (await dataBaseProvider().getSettingActivitiesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingActivitiesModel>();
if(lSettingActivitiesModeltmp!=null){

  lSettingActivitiesModel = lSettingActivitiesModeltmp;
  print(lSettingActivitiesModel.length);
  lSettingActivitiesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
  providerAddEditBufferProvider.setMax_SettingActivitiesModel( lSettingActivitiesModel.last.Index!+1 );

} else{
        lSettingActivitiesModel=[];
        providerAddEditBufferProvider.setMax_SettingActivitiesModel(1);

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
    lSettingActivitiesModel=[];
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
          //   "All SettingActivitiesModel in App",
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

                    lSettingActivitiesModel.forEach((element) async {
                      await basicInfo.updateDocFun(SettingActivitiesModel.staticNameCollection(),element.id.toString(),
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
                  "النشاطات التجارية الرئيسية",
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
                    // providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(0,new SettingActivitiesModel.fromMapID('', SettingActivitiesModel.staticToJsonID()));
                    // await new Future.delayed(new Duration(milliseconds: 500), ()
                    // {


                    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                    final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);

                    SettingActivitiesModel settingActivitiesModel= new SettingActivitiesModel.fromMapID('', SettingActivitiesModel.staticToJsonID());
                    settingActivitiesModel.Index = providerAddEditBufferProvider.Max_SettingActivitiesModel;
                    providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(1,settingActivitiesModel);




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
          lSettingActivitiesModel.length>0    ?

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
                  label: Expanded(child:Text("Title ActivitiesSystem",textAlign: TextAlign.center,)),
                ),

                DataColumn(
                  label: Expanded(child:Text("ActivitiesSystem Descrption",textAlign: TextAlign.center,)),
                ),


                DataColumn(
                  label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                ),

              ],
              rows: List.generate(
                lSettingActivitiesModel.length,
                    (index) => allUserDataRow(lSettingActivitiesModel[index],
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
  DataRow allUserDataRow(  SettingActivitiesModel settingActivitiesModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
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
           // lSettingActivitiesModel[index].Index =lSettingActivitiesModel[index].Index! - 1;
          }else{
            lSettingActivitiesModel[index].Index =lSettingActivitiesModel[index].Index! - 1;
            lSettingActivitiesModel[index-1].Index =lSettingActivitiesModel[index].Index! + 1;
            lSettingActivitiesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingActivitiesModel.staticNameCollection(),lSettingActivitiesModel[index].id.toString(),
            //     {'Index':lSettingActivitiesModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingActivitiesModel.staticNameCollection(),lSettingActivitiesModel[index-1].id.toString(),
            //     {'Index':lSettingActivitiesModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });
          }
        }, icon: Icon(Icons.arrow_upward_sharp))
        :
       SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
        ,
        Text(settingActivitiesModel.Index.toString(), overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false),
        beginSave==false?
        IconButton(onPressed: () async {
          if(index==(lSettingActivitiesModel.length-1)){
            // lSettingActivitiesModel[index].Index =lSettingActivitiesModel[index].Index! + 1;
          }else{
            lSettingActivitiesModel[index].Index =lSettingActivitiesModel[index].Index! + 1;
            lSettingActivitiesModel[index+1].Index =lSettingActivitiesModel[index].Index! - 1;
            lSettingActivitiesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingActivitiesModel.staticNameCollection(),lSettingActivitiesModel[index].id.toString(),
            //     {'Index':lSettingActivitiesModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingActivitiesModel.staticNameCollection(),lSettingActivitiesModel[index+1].id.toString(),
            //     {'Index':lSettingActivitiesModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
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
            Text("${settingActivitiesModel.ActivitiesSystem.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
       

        DataCell(
            Text("${settingActivitiesModel.ActivitiesSystemAr.toString()}\n${settingActivitiesModel.ActivitiesSystemEn.toString()}\n${settingActivitiesModel.ActivitiesSystemKr.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),




        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(  0, new SettingActivitiesModel.fromMapID('', SettingActivitiesModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setViewSettingActivitiesModelAddEdit(2, settingActivitiesModel);
                });
              },
            ),
          ],
        )),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.settingActivitiesModel.isBusyForDelete == true && providerAddEditBufferProvider.settingActivitiesModel.id == settingActivitiesModel.id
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
                                bool f = await basicInfo.deleteDocFun(SettingActivitiesModel.staticNameCollection(),settingActivitiesModel.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                if(f==true){

                                  // providerAddEditBufferProvider.deleteSettingActivitiesModel(settingActivitiesModel);
                                  // Future.delayed(Duration(milliseconds: 500),(){
                                    lSettingActivitiesModel.removeAt(index);
                                    providerAddEditBufferProvider.setMax_SettingActivitiesModel( lSettingActivitiesModel.last.Index!+1 );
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










