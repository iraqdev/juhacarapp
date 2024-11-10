import 'package:juhacar/constants.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';

import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/styles.dart';

import 'package:juhacar/model/juhacarModels/MyVehicleModel.dart';




class ListViewDataMyVehicleModelPage extends StatefulWidget {
  const ListViewDataMyVehicleModelPage({Key? key}) : super(key: key);

  @override
  _ListViewDataMyVehicleModelPageState createState() => _ListViewDataMyVehicleModelPageState();
}

class _ListViewDataMyVehicleModelPageState extends State<ListViewDataMyVehicleModelPage> {

  List<MyVehicleModel> lMyVehicleModel =[];
  @override
  void initState() {
    super.initState();

    getDataFuture();

  }
  List<SearchDynModel>? textExpr = [];
  bool beginLoad=false;
  getDataFuture() async {


    beginLoad=true;
    try{
      final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);

      final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
      //lMyVehicleModel = (await dataBaseProvider().getMyVehicleModelServiceFutureList())!.cast<MyVehicleModel>();
      List<MyVehicleModel>? lMyVehicleModeltmp =
      await dataBaseProvider()
          .getMyVehicleModelServiceFutureList(
          myUsersApp_Provider.userApp.token.toString(),
          0,
          200,
          '',
          null);

      if (lMyVehicleModeltmp != null) {
        lMyVehicleModel = lMyVehicleModeltmp;
        lMyVehicleModel.sort((a,b)=> a.Index!.compareTo(b.Index!));
        providerAddEditBufferProvider.setMax_MyVehicleModel( lMyVehicleModel.last.Index!+1 );

        // buildlistDropDownMenuItemATitlePropertyForAllAppModel();
      } else {
        lMyVehicleModel = [];
        providerAddEditBufferProvider.setMax_MyVehicleModel(1);
        // buildlistDropDownMenuItemATitlePropertyForAllAppModel();
      }
      beginLoad=false;
      setState(() {});
    }catch(exp){
      beginLoad=false;
      setState(() {

      });
    }




  }


  @override
  void dispose() {
    lMyVehicleModel=[];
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
          //   "All MyVehicleModel in App",
          //   style: Theme.of(context).textTheme.titleMedium,
          // ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width-20,
              height: 75,
              child: ElevatedButton.icon(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: defaultPadding * 1.5,
                    vertical:
                    defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                  ),
                ),
                onPressed: () async {
                  // providerAddEditBufferProvider.setViewMyVehicleModelAddEdit(0,new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));
                  // await new Future.delayed(new Duration(milliseconds: 500), ()
                  // {




                  MyVehicleModel myVehicleModel= new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID());
                  final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                  final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);

                  myVehicleModel.Index = providerAddEditBufferProvider.Max_MyVehicleModel;
                  myVehicleModel.UserId = myUsersApp_Provider.userApp.id.toString();

                  //beginSave=false;




                  providerAddEditBufferProvider.setViewMyVehicleModelAddEdit(2, myVehicleModel);




                  // });

                },
                icon: Icon(Icons.car_repair_sharp),
                label: Text("اضافة سيارة للكراج",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
              ),
            ),
          ),

          beginLoad==false?
          lMyVehicleModel.length>0    ?

          Expanded(
            child: SizedBox(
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
                    label: Expanded(child:Text("#",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("lcd",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Vehicle Type",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Body Style",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Make",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Model",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Year Make",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Car color",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Regional specifications",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("External specifications",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Internal specifications",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Fuel type",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Transmission type",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Paint condition",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Chassis condition",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Odometer",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Country",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Driving train",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Cylinder",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Engine size",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Engine type",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Type of plate number",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Damage Type",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Customs status",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("VIN/Lot Chassis number",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("nickname",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("Sweet for",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child:Text("gallery of images",textAlign: TextAlign.center,)),
                  ),


                  DataColumn(
                    label: Expanded(child: Text("Edit",textAlign: TextAlign.center,)),
                  ),
                  DataColumn(
                    label: Expanded(child: Text("Delete",textAlign: TextAlign.center)),
                  ),
                ],
                rows: List.generate(
                  lMyVehicleModel.length,
                      (index) => allUserDataRow(lMyVehicleModel[index],
                      providerAddEditBufferProvider, context,index),
                ),
              ),
            ),
          )
              :
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [Text('لا توجد مركبة محددة',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)],),
          )
              : CircularProgressIndicator()
        ],
      ),
    );
  }



  DataRow allUserDataRow(  MyVehicleModel myVehicleModel,GeneralProvider_provider providerAddEditBufferProvider, context,int index) {
    bool actionDo = false;


    return DataRow(
      color: WidgetStateColor.resolveWith(
            (states) => index % 2 == 0 ? Colors.grey.shade300 : Colors.white,
      ),
      cells: [


        DataCell(
            Text(myVehicleModel.Index.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.LCD.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.VehicleType.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.BodyStyle.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.MakeBrand.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.VehicleModel.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.YearMake.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.CarColor.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.RegionalSpecifications.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.ExternalSpecifications.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.InternalSpecifications.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.FuelType.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.TransmissionType.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.PaintCondition.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.ChassisCondition.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.Odometer.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.Country.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.DrivingTrain.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.Cylinder.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.EngineSize.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.EngineType.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.TypePlateNumber.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.DamageType.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.CustomsStatus.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.VINChassisNumber.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.nikeName.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.SweetForUsed.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),
        DataCell(
            Text(myVehicleModel.GalleryOfImages.toString(),
                overflow: TextOverflow.ellipsis, maxLines: 1, softWrap: false)),




        DataCell(Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () async {
                providerAddEditBufferProvider.setViewMyVehicleModelAddEdit(  0, new MyVehicleModel.fromMapID('', MyVehicleModel.staticToJsonID()));
                await new Future.delayed(new Duration(milliseconds: 500), () {
                  providerAddEditBufferProvider.setViewMyVehicleModelAddEdit(2, myVehicleModel);
                });
              },
            ),
          ],
        )),
        DataCell(
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                providerAddEditBufferProvider.myVehicleModel.isBusyForDelete == true && providerAddEditBufferProvider.myVehicleModel.id == myVehicleModel.id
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
                                // providerAddEditBufferProvider.deleteFileCloudFun(myVehicleModel);
                                providerAddEditBufferProvider.deleteMyVehicleModel(myVehicleModel);
                                Future.delayed(Duration(milliseconds: 500),(){
                                  lMyVehicleModel.removeAt(index);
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










