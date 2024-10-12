import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';

class NodejsModelViewSection extends StatelessWidget {
  const NodejsModelViewSection({Key? key}) : super(key: key);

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
                return Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 50,
                        width: 200,
                        child: ElevatedButton(
                          child: Text('Copy Model Name'),
                          onPressed: () async {
                            // String res = StrExm(cart, cart.NameClass);
                            await Clipboard.setData(
                                ClipboardData(text: "${cart.NameClass}.js"));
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
                            await Clipboard.setData(ClipboardData(text: res));
                          },
                        ),
                      ),
                    ),
                  ],
                );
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

    String fieldsInModels = """
""";

    cart.ListgenerateMod.forEach((element) {
      String typeF = "uuid";
      String inputF = element.ForEnter == true ? "true" : "false";
      String defaultF = """
""
""";

      if (element.NameVal.toString() != "id") {
        switch (element.TypeValue) {
          case 'String':
            {
              typeF = "string";
              defaultF = """
"${element.defaultF}"
""";
              break;
            }

          case 'int':
            {
              typeF = "integer";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : 0}
""";
              break;
            }
          case 'bigint':
            {
              typeF = "integer";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : 0}
""";
              break;
            }
          case 'double':
            {
              typeF = "double";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : 0.0}
""";
              break;
            }
          case 'DateTime':
            {
              typeF = "datetime";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : """ "" """}
""";
              break;
            }
          case 'Date':
            {
              typeF = "date";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : """ "" """}
""";
              break;
            }
          case 'time':
            {
              typeF = "time";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : """ "" """}
""";
              break;
            }
          case 'GeoPoint':
            {
              typeF = "point";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : """ "" """}
""";
              break;
            }
          case 'bool':
            {
              typeF = "boolean";
              defaultF = """
${element.defaultF.isNotEmpty ? element.defaultF : false}
""";
              break;
            }
          case 'dynamic':
            {
              typeF = "json"; //json
              defaultF = """
""
""";
              break;
            }
          case 'List<dynamic>':
            {
              typeF = "listjson";
              defaultF = """
""
""";
              break;
            }
          default:
            {
              typeF = "x";
              defaultF = """
            """;
            }
        }
      }

      fieldsInModels += """ {
        columnName: '${element.NameVal.toString()}',
        type: '${typeF}',
        input: ${inputF},
        default: ${defaultF}
      },\n""";
    });

    return """ 
const ${modelName} = {
  comment: 'table for ${modelName}',
  tabelname: '${modelName}',
  fields:
    [ 
    ${fieldsInModels}
    ]
};

module.exports = ${modelName};
        
 /*
 const ${modelName} = require("../models/${modelName}");
 const listCollection = { 
    "${modelName}": ${modelName},
 */
  """;
  }
}
