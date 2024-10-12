import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class GenerateTitleAboveGener extends StatelessWidget {
  const GenerateTitleAboveGener({Key? key}) : super(key: key);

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
                onTap: () async =>
                await Clipboard.setData(ClipboardData(text: StrExm(cart,cart.NameClass))),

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

    String res = StrExm(cart,cart.NameClass);
    return [
      TextSpan(text: res, style: TextStyle(color: Colors.white)),

    ];
  }
  String  StrExm(ManageGenerateMod_Provider cart ,String modelName){

    String smallModelName = modelName.toUnderNameClass();

    bool  hasListattach = false;
    bool  hasCompoBoxLocal = false;
    bool hasUpload =false;
    String fieldLogo ="";
    String CompoBoxLocalSetSelect = """""";
    cart.ListgenerateMod.forEach((element) {

      if(element.ForUpload==true){
        hasUpload =true;
        fieldLogo =   element.NameVal.toString() ;
      }
      if(element.TypeValVaildation=="AttachesTool"){
        hasListattach=true;
      }
      if (element.ForEnter == true) {
        if (element.itParentForThisModel == true) {
          CompoBoxLocalSetSelect += """
         ${smallModelName}.${element.NameVal} = 'select';
        """;
        }
        if (element.TypeValVaildation == 'CompoBoxLocal') {
         
          // when Finde Compcobox set select;

          CompoBoxLocalSetSelect += """
          ${smallModelName}.${element.NameVal} = 'select';
        """;
      }
        
        
        }

    });
    return """ 




import 'package:juhacar/constants.dart';
import 'package:juhacar/model/juhacarModels/${modelName}.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
${
        hasListattach==true?
            """
            import 'package:juhacar/myService/basicInfo.dart';
            import 'package:cloud_firestore/cloud_firestore.dart';
            """:
            """
            """
    }


class ${modelName}Managertitle extends StatelessWidget {
    ${modelName}Managertitle({Key? key,
  }) : super(key: key);
  
  ${
        hasListattach==true?
        """
 bool beginSave=false;
  BasicInfoFun basicInfoFun = new BasicInfoFun();
            """:
        """
            """
    }

  @override
  Widget build(BuildContext context) {
//    final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
    final Size _size = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "All ${modelName}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            ElevatedButton.icon(
              style: TextButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: defaultPadding * 1.5,
                  vertical:
                  defaultPadding / (Responsive.isMobile(context) ? 2 : 1),
                ),
              ),
              onPressed: () async {
                // providerAddEditBufferProvider.setView${modelName}AddEdit(0,new ${modelName}.fromMapID('', ${modelName}.staticToJsonID()));
                // await new Future.delayed(new Duration(milliseconds: 500), ()
                // {


                    ${
        
         hasListattach == true?
          """
          ${modelName} ${smallModelName}= new ${modelName}.fromMapID('', ${modelName}.staticToJsonID());
          $CompoBoxLocalSetSelect
          
          
          ${modelName} ${smallModelName}= new ${modelName}.fromMapID('', ${modelName}.staticToJsonID());
            final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
          ${smallModelName}.Index = providerAddEditBufferProvider.Max_${modelName};
          ${smallModelName}.idOrganization = providerUser.userApp.OrganizationID;
      
         // beginSave=true;
       
         DocumentReference docRef = await
         FirebaseFirestore.instance.collection(${modelName}.staticNameCollection()).add(${smallModelName}.toJson());
         ${smallModelName}.id = docRef.id;
       
          //beginSave=false;
        
      


           providerAddEditBufferProvider.setView${modelName}AddEdit(2, ${smallModelName});
          """
        :
          """
            final providerAddEditBufferProvider =   Provider.of<GeneralProvider_provider>(context, listen: false);
          final providerUser  = Provider.of<MyUsersApp_Provider>(context, listen: false);

          ${modelName} ${smallModelName}= new ${modelName}.fromMapID('', ${modelName}.staticToJsonID());
          ${smallModelName}.Index = providerAddEditBufferProvider.Max_${modelName};
          ${smallModelName}.idOrganization = providerUser.userApp.OrganizationID;
          providerAddEditBufferProvider.setView${modelName}AddEdit(1,${smallModelName});
          """

       
    
    
    
    
    }
                    
                  

                // });

              },
              icon: Icon(Icons.add),
              label: Text("اضافة جديد"),
            ),
          ],
        ),

      ],
    );
  }
}






  """;
  }





}
