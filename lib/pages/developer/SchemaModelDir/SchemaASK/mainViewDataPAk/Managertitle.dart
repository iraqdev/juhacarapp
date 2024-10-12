



import 'package:juhacar/constants.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class ATitlePropertyForAllAppModelManagertitle extends StatelessWidget {
  ATitlePropertyForAllAppModelManagertitle({Key? key,
  }) : super(key: key);

  bool beginSave=false;



  @override
  Widget build(BuildContext context) {
//    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
    final Size _size = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "كل المواصفات الرئيسية",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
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
                  // providerAddEditBufferProvider.setViewATitlePropertyForAllAppModelAddEdit(0,new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID()));
                  // await new Future.delayed(new Duration(milliseconds: 500), ()
                  // {
                  final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);


                  ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel= new ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID());

                  aTitlePropertyForAllAppModel.ATitlePropertyTypeValue= 'select';

                  aTitlePropertyForAllAppModel.ATitlePropertyTypeInput = 'select';

                  aTitlePropertyForAllAppModel.ATitlePropertyTypeFillter = 'select';




                  final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
                  aTitlePropertyForAllAppModel.Index = providerAddEditBufferProvider.Max_ATitlePropertyForAllAppModel;


                  // beginSave=true;

                  // aTitlePropertyForAllAppModel.id = docRef.id;

                  //beginSave=false;




                  providerAddEditBufferProvider.setViewATitlePropertyForAllAppModelAddEdit(1, aTitlePropertyForAllAppModel);




                  // });

                },
                icon: Icon(Icons.add),
                label: Text("اضافة جديد"),
              ),
            ),
          ],
        ),

      ],
    );
  }
}






