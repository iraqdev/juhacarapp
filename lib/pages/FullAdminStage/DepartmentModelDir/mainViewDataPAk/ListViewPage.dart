import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';




class ListViewDataSettingDepartmentModelPage extends StatefulWidget {
  const ListViewDataSettingDepartmentModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataSettingDepartmentModelPageState createState() => _ListViewDataSettingDepartmentModelPageState();
}

class _ListViewDataSettingDepartmentModelPageState extends State<ListViewDataSettingDepartmentModelPage> {

  List<SettingDepartmentModel> lSettingDepartmentModel =[];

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
      List<SettingDepartmentModel>? lSettingDepartmentModeltmp =  await dataBaseProvider().getSettingDepartmentModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
            0,
           200,
          '',
          null) ;
      //lSettingDepartmentModel = (await dataBaseProvider().getSettingDepartmentModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingDepartmentModel>();
if(lSettingDepartmentModeltmp!=null){

  lSettingDepartmentModel = lSettingDepartmentModeltmp;
  print(lSettingDepartmentModel.length);
  lSettingDepartmentModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
  providerAddEditBufferProvider.setMax_SettingDepartmentModel( lSettingDepartmentModel.last.Index!+1 );

} else{
        lSettingDepartmentModel=[];
        providerAddEditBufferProvider.setMax_SettingDepartmentModel(1);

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
    lSettingDepartmentModel=[];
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
          //   "All SettingDepartmentModel in App",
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

                    lSettingDepartmentModel.forEach((element) async {
                      await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),element.id.toString(),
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
                  "كل اقسام النظام الرئيسية",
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
                    // providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(0,new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));
                    // await new Future.delayed(new Duration(milliseconds: 500), ()
                    // {


                    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                    final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);

                    SettingDepartmentModel settingDepartmentModel= new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID());
                    settingDepartmentModel.Index = providerAddEditBufferProvider.Max_SettingDepartmentModel;
                    providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(1,settingDepartmentModel);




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
          lSettingDepartmentModel.length>0    ?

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
                  label: Expanded(child:Text("Title Department",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Department Logo",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Department Descrption",textAlign: TextAlign.center,)),
                ),


                DataColumn(
                  label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                ),

              ],
              rows: List.generate(
                lSettingDepartmentModel.length,
                    (index) => allUserDataRow(lSettingDepartmentModel[index],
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
  DataRow allUserDataRow(  SettingDepartmentModel settingDepartmentModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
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
           // lSettingDepartmentModel[index].Index =lSettingDepartmentModel[index].Index! - 1;
          }else{
            lSettingDepartmentModel[index].Index =lSettingDepartmentModel[index].Index! - 1;
            lSettingDepartmentModel[index-1].Index =lSettingDepartmentModel[index].Index! + 1;
            lSettingDepartmentModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),lSettingDepartmentModel[index].id.toString(),
            //     {'Index':lSettingDepartmentModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),lSettingDepartmentModel[index-1].id.toString(),
            //     {'Index':lSettingDepartmentModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });
          }
        }, icon: Icon(Icons.arrow_upward_sharp))
        :
       SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
        ,
        Text(settingDepartmentModel.Index.toString(), overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false),
        beginSave==false?
        IconButton(onPressed: () async {
          if(index==(lSettingDepartmentModel.length-1)){
            // lSettingDepartmentModel[index].Index =lSettingDepartmentModel[index].Index! + 1;
          }else{
            lSettingDepartmentModel[index].Index =lSettingDepartmentModel[index].Index! + 1;
            lSettingDepartmentModel[index+1].Index =lSettingDepartmentModel[index].Index! - 1;
            lSettingDepartmentModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),lSettingDepartmentModel[index].id.toString(),
            //     {'Index':lSettingDepartmentModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingDepartmentModel.staticNameCollection(),lSettingDepartmentModel[index+1].id.toString(),
            //     {'Index':lSettingDepartmentModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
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
            Text("${settingDepartmentModel.Department.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 2, softWrap: false)),
        DataCell(
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 40,
            child:


            CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 39,


              backgroundImage:

              settingDepartmentModel.DepartmentLogoMain!=null ?
              Image.network(
                '${firebaseUploadPublicUrl(settingDepartmentModel.DepartmentLogoMain!.filename.toString())}',
                loadingBuilder: (BuildContext context, Widget child,
                    ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                fit: BoxFit.fitHeight,
                errorBuilder: (context, exception, stackTrack) => Icon(
                  Icons.error,
                  size: 32,
                ),
                height: 114,
                width: 114,
                // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                headers: {
                  'Content-Type': 'application/json; charset=UTF-8',
                  'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                },



              ).image
                  :
              Image.asset("assets/icons/gallery.png").image,
            )

            ,
          )

          ,
        ),


        DataCell(
            Text("${settingDepartmentModel.DepartmentAr.toString()}\n${settingDepartmentModel.DepartmentEn.toString()}\n${settingDepartmentModel.DepartmentKr.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),




        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(  0, new SettingDepartmentModel.fromMapID('', SettingDepartmentModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setViewSettingDepartmentModelAddEdit(2, settingDepartmentModel);
                });
              },
            ),
          ],
        )),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.settingDepartmentModel.isBusyForDelete == true && providerAddEditBufferProvider.settingDepartmentModel.id == settingDepartmentModel.id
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
                                bool f = await basicInfo.deleteDocFun(SettingDepartmentModel.staticNameCollection(),settingDepartmentModel.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                if(f==true){

                                  // providerAddEditBufferProvider.deleteSettingDepartmentModel(settingDepartmentModel);
                                  // Future.delayed(Duration(milliseconds: 500),(){
                                    lSettingDepartmentModel.removeAt(index);
                                    providerAddEditBufferProvider.setMax_SettingDepartmentModel( lSettingDepartmentModel.last.Index!+1 );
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










