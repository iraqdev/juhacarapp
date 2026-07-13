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

import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';




class ListViewDataSettingCategoriesModelPage extends StatefulWidget {
  const ListViewDataSettingCategoriesModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataSettingCategoriesModelPageState createState() => _ListViewDataSettingCategoriesModelPageState();
}

class _ListViewDataSettingCategoriesModelPageState extends State<ListViewDataSettingCategoriesModelPage> {

  List<SettingCategoriesModel> lSettingCategoriesModel =[];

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
      List<SettingCategoriesModel>? lSettingCategoriesModeltmp =  await dataBaseProvider().getSettingCategoriesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString(),
            0,
           200,
          '',
          null) ;
      //lSettingCategoriesModel = (await dataBaseProvider().getSettingCategoriesModelServiceFutureList(myUsersApp_Provider.userApp.token.toString()))!.cast<SettingCategoriesModel>();
if(lSettingCategoriesModeltmp!=null){

  lSettingCategoriesModel = lSettingCategoriesModeltmp;
  print(lSettingCategoriesModel.length);
  lSettingCategoriesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
  providerAddEditBufferProvider.setMax_SettingCategoriesModel( lSettingCategoriesModel.last.Index!+1 );

} else{
        lSettingCategoriesModel=[];
        providerAddEditBufferProvider.setMax_SettingCategoriesModel(1);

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
    lSettingCategoriesModel=[];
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
          //   "All SettingCategoriesModel in App",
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

                    lSettingCategoriesModel.forEach((element) async {
                      await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),element.id.toString(),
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
                  "فئات اقسام النظام ",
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
                    // providerAddEditBufferProvider.setViewSettingCategoriesModelAddEdit(0,new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID()));
                    // await new Future.delayed(new Duration(milliseconds: 500), ()
                    // {


                    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                    final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);

                    SettingCategoriesModel settingCategoriesModel= new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID());
                    settingCategoriesModel.Index = providerAddEditBufferProvider.Max_SettingCategoriesModel;
                    providerAddEditBufferProvider.setViewSettingCategoriesModelAddEdit(1,settingCategoriesModel);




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
          lSettingCategoriesModel.length>0    ?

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
                  label: Expanded(child:Text("Title Categories",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Categories Logo",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child:Text("Categories Descrption",textAlign: TextAlign.center,)),
                ),

                DataColumn(
                  label: Expanded(child: Text("Status",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                ),
                DataColumn(
                  label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                ),

              ],
              rows: List.generate(
                lSettingCategoriesModel.length,
                    (index) => allUserDataRow(lSettingCategoriesModel[index],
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
  DataRow allUserDataRow(  SettingCategoriesModel settingCategoriesModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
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
           // lSettingCategoriesModel[index].Index =lSettingCategoriesModel[index].Index! - 1;
          }else{
            lSettingCategoriesModel[index].Index =lSettingCategoriesModel[index].Index! - 1;
            lSettingCategoriesModel[index-1].Index =lSettingCategoriesModel[index].Index! + 1;
            lSettingCategoriesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),lSettingCategoriesModel[index].id.toString(),
            //     {'Index':lSettingCategoriesModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),lSettingCategoriesModel[index-1].id.toString(),
            //     {'Index':lSettingCategoriesModel[index-1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // beginSave=false;
            setState(() {

            });
          }
        }, icon: Icon(Icons.arrow_upward_sharp))
        :
       SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
        ,
        Text(settingCategoriesModel.Index.toString(), overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false),
        beginSave==false?
        IconButton(onPressed: () async {
          if(index==(lSettingCategoriesModel.length-1)){
            // lSettingCategoriesModel[index].Index =lSettingCategoriesModel[index].Index! + 1;
          }else{
            lSettingCategoriesModel[index].Index =lSettingCategoriesModel[index].Index! + 1;
            lSettingCategoriesModel[index+1].Index =lSettingCategoriesModel[index].Index! - 1;
            lSettingCategoriesModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
            // beginSave=true;
            // setState(() {
            //
            // });
            // print('beginEdit');
            //
            // final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            //
            // await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),lSettingCategoriesModel[index].id.toString(),
            //     {'Index':lSettingCategoriesModel[index].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
            //
            // await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),lSettingCategoriesModel[index+1].id.toString(),
            //     {'Index':lSettingCategoriesModel[index+1].Index},myUsersApp_Provider.userApp.token.toString() ,context,2);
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
            Text("${settingCategoriesModel.DepartmentId.toString()}\n${settingCategoriesModel.Categories.toString()}",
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

              settingCategoriesModel.CategoriesLogoMain!=null ?
              Image.network(
                '${firebaseUploadPublicUrl(settingCategoriesModel.CategoriesLogoMain!.filename.toString())}',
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
            Text("${settingCategoriesModel.CategoriesAr.toString()}\n${settingCategoriesModel.CategoriesEn.toString()}\n${settingCategoriesModel.CategoriesKr.toString()}",
                overflow: TextOverflow.ellipsis, maxLines: 3, softWrap: false)),


        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text(settingCategoriesModel.CategoriesStatus.toString(),style: TextStyle(color:settingCategoriesModel.CategoriesStatus.toString()=='Hold'?Colors.red: Colors.green,fontWeight: FontWeight.bold,fontSize: 16),),
                ),
                providerAddEditBufferProvider.settingCategoriesModel.isBusyForDelete == true && providerAddEditBufferProvider.settingCategoriesModel.id == settingCategoriesModel.id
                    ?SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
                    :
                IconButton(
                  icon: Icon(settingCategoriesModel.CategoriesStatus.toString()=='Hold'?Icons.upload:Icons.download),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: new Text("Alert!!"),
                          content: new Text(settingCategoriesModel.CategoriesStatus.toString()=='Hold'?"سيتم اطلاق الفئة، هل انت متاكد":"سيتم ايقاف الفئة"),
                          actions: <Widget>[
                        // settingCategoriesModel.isBusyForDelete==false?
                                ElevatedButton(
                              style: Styles.styleBtn,
                              child: new Text("نعم"),
                              onPressed: () async {




                                if(settingCategoriesModel.CategoriesStatus.toString()=='Hold'){
                                  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                  settingCategoriesModel.CategoriesStatus='Ready';
                                  settingCategoriesModel.isBusyForDelete=true;
                                  setState(() {});
                                  bool f = await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),settingCategoriesModel.id.toString(),settingCategoriesModel.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(), context);
                                  if(f==true){
                                    settingCategoriesModel.isBusyForDelete=false;
                                    setState(() {});
                                  }else{
                                    showSnackBar(
                                      context,
                                      'Model select is empty',
                                    );
                                    settingCategoriesModel.CategoriesStatus='Hold';
                                    settingCategoriesModel.isBusyForDelete=false;
                                    setState(() {});
                                  }
                                }else{
                                  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                  settingCategoriesModel.CategoriesStatus='Hold';
                                  settingCategoriesModel.isBusyForDelete=true;
                                  setState(() {});
                                  bool f = await basicInfo.updateDocFun(SettingCategoriesModel.staticNameCollection(),settingCategoriesModel.id.toString(),settingCategoriesModel.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(), context);
                                  if(f==true){
                                    settingCategoriesModel.isBusyForDelete=false;
                                    setState(() {});
                                  }else{
                                    showSnackBar(
                                      context,
                                      'Model select is empty',
                                    );
                                    settingCategoriesModel.CategoriesStatus='Ready';
                                    settingCategoriesModel.isBusyForDelete=false;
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

        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setViewSettingCategoriesModelAddEdit(  0, new SettingCategoriesModel.fromMapID('', SettingCategoriesModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setViewSettingCategoriesModelAddEdit(2, settingCategoriesModel);
                });
              },
            ),
          ],
        )),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.settingCategoriesModel.isBusyForDelete == true && providerAddEditBufferProvider.settingCategoriesModel.id == settingCategoriesModel.id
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
                                bool f = await basicInfo.deleteDocFun(SettingCategoriesModel.staticNameCollection(),settingCategoriesModel.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                if(f==true){

                                  // providerAddEditBufferProvider.deleteSettingCategoriesModel(settingCategoriesModel);
                                  // Future.delayed(Duration(milliseconds: 500),(){
                                    lSettingCategoriesModel.removeAt(index);
                                    providerAddEditBufferProvider.setMax_SettingCategoriesModel( lSettingCategoriesModel.last.Index!+1 );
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










