import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

// 6 color
// Colors.orange
// Colors.green
// Colors.white

class ModelDartViewSection extends StatelessWidget {
  const ModelDartViewSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 900,
        width: double.infinity,
        decoration: BoxDecoration(color: Styles.defaultDarkWhiteColor),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<ManageGenerateMod_Provider>(
                  builder: (context, cart, child) {
                    return
                      Row(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 200,
                            child: ElevatedButton(
                              child: Text('Copy Model Name'),
                              onPressed: () async {
                                // String res = StrExm(cart, cart.NameClass);
                                await Clipboard.setData(ClipboardData(text:"${cart.NameClass}"));
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 200,
                            child: ElevatedButton(
                              child: Text('Copy All'),
                              onPressed: () async {
                                String res = StrExm(cart, cart.NameClass);
                                await Clipboard.setData(
                                    ClipboardData(text:res));
                              },
                            ),
                          ),
                        ),

                      ],)
                    ;
                  }),
              Consumer<ManageGenerateMod_Provider>(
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
                  })
            ],
          ),
        ));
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

    String fieldsInModels = """""";

    // cart.ListgenerateMod.forEach((element) {
    //   String typeF = "text";
    //   String notNullF ="";// element.NotRequired == true ? "" : " NOT NULL ";
    //   String defaultF = "";
    //
    //   if (element.NameVal.toString() != "id" && element.NameVal.toString() != "dob") {
    //     switch (element.TypeValue) {
    //       case 'String':
    //         {
    //           typeF = "text";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT "${element.defaultF}" """ : """ COLLATE pg_catalog."default" """;
    //           break;
    //         }
    //
    //       case 'int':
    //         {
    //           typeF = "integer";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //           break;
    //         }
    //       case 'double':
    //         {
    //           typeF = "double precision";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //
    //           break;
    //         }
    //       case 'DateTime':
    //         {
    //           typeF = "time";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //           break;
    //         }
    //       case 'Date':
    //         {
    //           typeF = "date";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //           break;
    //         }
    //
    //       case 'GeoPoint':
    //         {
    //           typeF = "point";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //           break;
    //         }
    //       case 'bool':
    //         {
    //           typeF = "boolean";
    //           defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
    //           break;
    //         }
    //       case 'dynamic':
    //         {
    //           typeF = "json"; //json
    //           defaultF ="";// element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : """ COLLATE pg_catalog."default" """;
    //           break;
    //         }
    //       case 'List<dynamic>':
    //         {
    //           typeF = "json[]";
    //           defaultF ="";// element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : """ COLLATE pg_catalog."default" """;
    //           break;
    //         }
    //       default:
    //         {
    //           typeF = "x";
    //           defaultF = """""";
    //         }
    //     }
    //
    //     fieldsInModels += """ "${element.NameVal.toString()}" ${typeF} ${defaultF} ${notNullF} ,\n""";
    //   }
    //
    //
    // });



    String importModuleStr="""""";
    String InitFields =""" """;
    String DeclareFields =""" """;
    String staticNameFaild =""" """;
    String setDynValFields=""" """;
    String getDynValFields=""" """;
    String getTransEnFields=""" """;
    String getTransArFields=""" """;
    String getTransKrFields=""" """;
    String staticHeaderToCSVFields=""" """;
    String staticWhoFromLocalFields=""" """;

    String staticToJsonIDFields=""" """;



    String convertObjectToDynamics = """ """;
    String toDataToCSVFields=""" """;
    String toJsonFields=""" """;
    String toJsonIDFields=""" """;
    String toJsonWithOutImageFields=""" """;
    String toJsonToUploadFields=""" """;

    String fromMapIDFields=""" """;


    cart.ListgenerateMod.forEach((element) {
      InitFields += """ this.${element.NameVal}, \n""";
      staticHeaderToCSVFields += """ '${element.NameVal}',\n""";

      if(element.TypeSource=='LocalDB'){
        staticWhoFromLocalFields +=""" '${element.NameVal}',\n""";
      }
      staticNameFaild+=
      """ 
        static String  ${element.NameVal}FN () {
            return  '${element.NameVal}' ;
          } 
      """;
      setDynValFields +=
      """
      \n
      case '${element.NameVal}':
        {
          this.${element.NameVal} = dynVal;
          break;
        }
      """;

      getDynValFields +=
      """
      \n
      case '${element.NameVal}':
        {
          return this.${element.NameVal};
        }
      """;

      getTransEnFields +=
      """
      \n
      case '${element.NameVal}':
              {
                return '${element.forShowEnglish}';
              }
      """;
      getTransArFields +=
      """
      \n
      case '${element.NameVal}':
              {
                return '${element.forShowArabic}';
              }
      """;
      getTransKrFields +=
      """
      \n
      case '${element.NameVal}':
              {
                return '${element.forShowKurdi}';
              }
      """;


      switch (element.TypeValue) {
        case 'String':
          {
            DeclareFields += """ String? ${element.NameVal}; \n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? '',\n""";
            staticToJsonIDFields += """ '${element.NameVal}': '',\n""";

            if(element.NameVal.toString()!='id'){ toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";}
            toJsonIDFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";
            if(element.NameVal.toString()!='id'){ toJsonWithOutImageFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";}
            if(element.NameVal.toString()!='id'){ toJsonToUploadFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";}


            if (element.NameVal.toString() != "id"  ) {
              fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}'] ?? '';\n""";
            }
            break;
          }

        case 'int':
          {
            DeclareFields += """ int? ${element.NameVal}; \n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? 0,\n""";
            staticToJsonIDFields += """ '${element.NameVal}': 0,\n""";
            toJsonFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonIDFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonToUploadFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}'] ?? 0;\n""";


            break;
          }
        case 'bigint':
          {
            DeclareFields += """ int? ${element.NameVal}; \n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? 0,\n""";
            staticToJsonIDFields += """ '${element.NameVal}': 0,\n""";
            toJsonFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonIDFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            toJsonToUploadFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0,\n""";
            // fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}'] ?? 0;\n""";
            fromMapIDFields += """ this.${element.NameVal} = int.parse(mapData['${element.NameVal}']!=null? mapData['${element.NameVal}'].toString(): "0") ;\n""";
            // int.parse(mapData['Index']!=null? mapData['Index'].toString(): "0") ;

            break;
          }
        case 'double':
          {
            DeclareFields += """ double? ${element.NameVal}; \n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? 0.0,\n""";
            staticToJsonIDFields += """ '${element.NameVal}':0.0,\n""";

            toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonIDFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonToUploadFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";

         //   fromMapIDFields += """this.${element.NameVal} = double.parse(mapData['${element.NameVal}']!=null? mapData['${element.NameVal}'].toString():"0.0");\n""";
            fromMapIDFields += """this.${element.NameVal} = double.parse(mapData['${element.NameVal}'].toString())  ?? 0.0;\n""";
//double.parse(mapData['PriceVal'].toString())  ?? 0.0;
            break;
          }
        case 'DateTime':
          {
            DeclareFields += """ DateTime? ${element.NameVal}; \n""";
            toDataToCSVFields +=
            """ instance.${element.NameVal} != null ? instance.${element
                .NameVal}!.toIso8601String() : '',\n""";
            staticToJsonIDFields +=
            """ '${element.NameVal}': DateTime.now().toIso8601String(),\n""";
            toJsonFields += """ '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            toJsonIDFields += """ '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            toJsonWithOutImageFields += """ '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            toJsonToUploadFields += """ '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            fromMapIDFields += """ this.${element.NameVal} = mapData['${element
                .NameVal}'] == null ? null : DateTime.parse(mapData['${element
                .NameVal}']);\n""";

            break;
          }
        case 'Date':
          {
            DeclareFields += """ DateTime? ${element.NameVal}; \n""";
            toDataToCSVFields +=
            """ instance.${element.NameVal} != null ? instance.${element
                .NameVal}!.toIso8601String() : '',\n""";
            staticToJsonIDFields +=
            """ '${element.NameVal}': DateTime.now().toIso8601String(),\n""";
            toJsonFields += """ '${element.NameVal}': instance.${element
                .NameVal} != null ? instance.${element
                .NameVal}!.toIso8601String() : '',\n""";
            toJsonIDFields +=""" '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";
            toJsonToUploadFields +=""" '${element.NameVal}': instance.${element.NameVal} != null ? instance.${element.NameVal}!.toIso8601String() : '',\n""";


            fromMapIDFields += """ this.${element.NameVal} = mapData['${element
                .NameVal}'] == null ? null : DateTime.parse(mapData['${element
                .NameVal}']);\n""";
            break;
          }

        case 'GeoPoint':
          {
            DeclareFields += """ GeoPoint? ${element.NameVal}; \n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? 0.0,\n""";
            staticToJsonIDFields += """ '${element.NameVal}':0.0,\n""";

            toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonIDFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";
            toJsonToUploadFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? 0.0,\n""";

            fromMapIDFields += """ this.${element.NameVal} = mapData['${element
                .NameVal}'] ?? 0.0;\n""";
            break;
          }
        case 'bool':
          {
            DeclareFields += """ bool? ${element.NameVal}; \n""";
            staticToJsonIDFields += """ '${element.NameVal}':false,\n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? false,\n""";

            toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? false,\n""";
            toJsonIDFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? false,\n""";
            toJsonWithOutImageFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? false,\n""";
            toJsonToUploadFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? false,\n""";


            fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}'] ?? false;\n""";
            break;
          }
        case 'dynamic':
          {

            importModuleStr += """\nimport '${element.ObjectDynamic}.dart';""";

            DeclareFields +=  """ ${element.ObjectDynamic}? ${element.NameVal}; \n""";
            staticToJsonIDFields += """ '${element.NameVal}':null,\n""";

            convertObjectToDynamics +="""\nMap<String,dynamic>? ${element.NameVal}tmp= null;
    try{
      ${element.NameVal}tmp = instance.${element.NameVal}!.toJsonID();
    }catch(exp){

    }\n""";

            toDataToCSVFields += """ ${element.NameVal}tmp,\n""";
            toJsonFields += """ '${element.NameVal}': ${element.NameVal}tmp,\n""";
            toJsonIDFields += """ '${element.NameVal}': ${element.NameVal}tmp,\n""";

            toJsonToUploadFields += """ '${element.NameVal}': ${element.NameVal}tmp,\n""";


            if(element.ForUpload==false){
              toJsonWithOutImageFields += """ '${element.NameVal}': ${element.NameVal}tmp,\n""";
            }

            fromMapIDFields +=""" this.${element.NameVal} = (mapData['${element.NameVal}'] != null  && mapData['${element.NameVal}'] !='')?${element.ObjectDynamic}.fromMap(mapData['${element.NameVal}']): ${element.ObjectDynamic}.fromMap(${element.ObjectDynamic}.staticToJsonID()) ; \n""";

            // DeclareFields +=
            // """ Map<String, dynamic>? ${element.NameVal}; \n""";
            // staticToJsonIDFields += """ '${element.NameVal}':null,\n""";
            // toDataToCSVFields += """ instance.${element.NameVal} ?? null,\n""";
            //
            // toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? null,\n""";
            // toJsonIDFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? null,\n""";
            //
            // toJsonToUploadFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? null,\n""";
            // fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}']==''?null: mapData['${element.NameVal}'] ;\n""";
            //
            // if(element.ForUpload==false){
            //   toJsonWithOutImageFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? null,\n""";
            // }
            break;
          }
        case 'List<dynamic>':
          {



            importModuleStr += """\nimport '${element.ObjectDynamic}.dart';""";
            DeclareFields +=  """ List<${element.ObjectDynamic}>? ${element.NameVal}; \n""";

            staticToJsonIDFields += """ '${element.NameVal}':[],\n""";

            convertObjectToDynamics +=
            """
             List<dynamic> ld${element.NameVal}=[];
              try{
                instance.${element.NameVal}!.forEach((element${element.NameVal}) {
                  ld${element.NameVal}.add(element${element.NameVal}.toJsonID());
                });
              }catch(exp){
                ld${element.NameVal}=[];
              }
            \n
            """;

            toDataToCSVFields += """ ld${element.NameVal},\n"""; //ldListDepartmentActive

            toJsonFields += """ '${element.NameVal}': ld${element.NameVal},\n""";//  toJsonFields += """ '${element.NameVal}':  instance.${element.NameVal} ?? [],\n""";
            toJsonIDFields += """ '${element.NameVal}': ld${element.NameVal},\n""";

            if(element.ForUpload==false){
              toJsonWithOutImageFields += """ '${element.NameVal}': ld${element.NameVal},\n""";
            }
            toJsonToUploadFields += """ '${element.NameVal}': ld${element.NameVal},\n""";

            fromMapIDFields +=
            """
            try{
                this.${element.NameVal} =[];
                if(mapData['${element.NameVal}']!=null){
          
                        if(mapData['${element.NameVal}'].runtimeType == List<dynamic>)
                        {
                          //print('not else ${element.NameVal}');
                          List<dynamic> ld = mapData['${element.NameVal}'];
                     
                          List<Map<String,dynamic>>? lmd=[];
                          ld.forEach((element) {
                            if(element !=null ){
                              lmd.add(element);
                            }
                          });
                          List<${element.ObjectDynamic}>? ${element.NameVal}tmp=[];
                          lmd.forEach((element) {
                            ${element.ObjectDynamic} ${element.ObjectDynamic!.toLowerCase()}tmp = new ${element.ObjectDynamic}.fromMap(element);         
                            ${element.NameVal}tmp.add(${element.ObjectDynamic!.toLowerCase()}tmp);
                          });
                          this.${element.NameVal} =${element.NameVal}tmp.toList();
                        }else{
                          print('else ${element.NameVal}');
                          this.${element.NameVal} =mapData['${element.NameVal}'];
                        }
          
                  }else{
                    this.${element.NameVal} =[];
                  }
                }catch(exp){
                  this.${element.NameVal} =[];
                }
             \n""";
            break;
          }
        default:
          {
            DeclareFields += """ String? ${element.NameVal}; \n""";
            staticToJsonIDFields += """ '${element.NameVal}':'',\n""";
            toDataToCSVFields += """ instance.${element.NameVal} ?? '',\n""";

            toJsonFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";
            toJsonIDFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";
            toJsonWithOutImageFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";
            toJsonToUploadFields +=""" '${element.NameVal}':  instance.${element.NameVal} ?? '',\n""";

            fromMapIDFields += """ this.${element.NameVal} = mapData['${element.NameVal}'] ?? '';\n""";
          }
      }

    });
    //this.id,

    return
      """ 
import 'dart:io';      
import 'dart:typed_data';  
${importModuleStr}\n
class ${modelName} { 

  ${modelName}(
      [ 
      ${InitFields}
      ]);

 ${DeclareFields}
  File? photoF;
  Uint8List? datatoUpload;
  Uint8List? thumbaleDatatoUpload;
  String? mime = '';
  int filesize = 0;
  bool isBusyForDelete = false;
  int AddEditMode=1;
  bool checkForDelete = false;
  bool checkForUpdate = false;
   

  String? AllFieldWantSearchToAdminOffice() {
    return " ";
  }
 static String staticNameCollection() {
    return '${modelName}';
  }
  
  ${staticNameFaild}
  
  
  
  
  
  void setDynVal(String field, dynamic dynVal) {
    switch (field) {
     ${setDynValFields}
    }
  }

  dynamic getDynVal(String field) {
    switch (field) {
      ${getDynValFields}


    }
  }

  String getTransEnAr(String field, String loc) {
    switch (loc) {
      case 'en':
        {
          switch (field) {
            
            ${getTransEnFields}

            default:
              return 'non';
          }
        }
      case 'ar':
        {
          switch (field) {
          
           ${getTransArFields}

            default:
              return 'non';
          }
        }
      case 'kr':
        {
          switch (field) {
           
           ${getTransKrFields}

            default:
              return 'non';
          }
        }
      default:
        return 'non';
    }
  }

  static List<String> staticHeaderToCSV() {
    return [
      ${staticHeaderToCSVFields}
    ];
  }
  static List<String> ListWhoFromLocal() {
    return [
      ${staticWhoFromLocalFields}

    ];
  }
  
  static Map<String, dynamic> staticToJsonID() {
    return <String, dynamic>{
       ${staticToJsonIDFields}
    };
  }
  
  
  List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
  List<dynamic> _itemToDataToCSV(${modelName} instance) {
  ${convertObjectToDynamics}
    return [
    ${toDataToCSVFields}
      
    ];
  }

  
    Map<String, dynamic>  toJson ()  => _itemtoJson(this);
  Map<String, dynamic>  _itemtoJson(${modelName}   instance) {
  ${convertObjectToDynamics}
    return  <String, dynamic>{

       ${toJsonFields}
       //without id 
    };
  }

  Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
  Map<String, dynamic>  _itemtoJsonID(${modelName}   instance) {
  ${convertObjectToDynamics}
    return  <String, dynamic>{ 
       ${toJsonIDFields}
       //all
    };
  }

  Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
  Map<String, dynamic>  _itemtoJsonWithOutImage(${modelName}   instance) {
  ${convertObjectToDynamics}
    return  <String, dynamic>{

      ${toJsonWithOutImageFields}
      //without upload_fields and id  
    };
  }

  Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
  Map<String, dynamic>  _itemtoJsonToUpload(${modelName}   instance) {
  ${convertObjectToDynamics}
    return  <String, dynamic>{

      ${toJsonToUploadFields}

      'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
    };
  }
  
  ${modelName}.fromMap(Map<String, dynamic> mapData) { 
    this.id = mapData['id'] ?? '';
    ${fromMapIDFields}
  }
  
  ${modelName}.fromMapID(String? did, Map<String, dynamic> mapData) {
      this.id = did;
      ${fromMapIDFields} 
  }
  
     ${modelName}.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {

    this.id = did;
     ${fromMapIDFields} 
    this.datatoUpload  = mapData['datatoUpload'] ;
    this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;
  

  }
}
 """;

  }



}
