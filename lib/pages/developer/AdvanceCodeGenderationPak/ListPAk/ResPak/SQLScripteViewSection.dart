import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';



class SQLScripteViewSection extends StatelessWidget {
  const SQLScripteViewSection({Key? key}) : super(key: key);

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

    cart.ListgenerateMod.forEach((element) {
      String typeF = "text";
      String notNullF ="";// element.NotRequired == true ? "" : " NOT NULL ";
      String defaultF = "";

      if (element.NameVal.toString() != "id" && element.NameVal.toString() != "dob") {
        switch (element.TypeValue) {
          case 'String':
            {
              typeF = "text";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT "${element.defaultF}" """ : """ COLLATE pg_catalog."default" """;
              break;
            }

          case 'int':
            {
              typeF = "integer";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'bigint':
            {
              typeF = "bigint";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'double':
            {
              typeF = "double precision";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";

              break;
            }
          case 'DateTime':
            {
              typeF = "timestamp with time zone";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
            //timestamp with time zone
          case 'Date':
            {
              typeF = "date";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'time':
            {
              typeF = "time";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'GeoPoint':
            {
              typeF = "point";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'bool':
            {
              typeF = "boolean";
              defaultF = element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : "";
              break;
            }
          case 'dynamic':
            {
              typeF = "json"; //json
              defaultF ="";// element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : """ COLLATE pg_catalog."default" """;
              break;
            }
          case 'List<dynamic>':
            {
              typeF = "jsonb[]";
              defaultF ="";// element.defaultF.isNotEmpty? """ DEFAULT ${element.defaultF} """ : """ COLLATE pg_catalog."default" """;
              break;
            }
          default:
            {
              typeF = "x";
              defaultF = """""";
            }
        }

        fieldsInModels += """ "${element.NameVal.toString()}" ${typeF} ${defaultF} ${notNullF} ,\n""";
      }


    });

    return
""" 
-- Table: public.${modelName}

-- DROP TABLE IF EXISTS public."${modelName}";

CREATE TABLE IF NOT EXISTS public."${modelName}"
(
    id text COLLATE pg_catalog."default" NOT NULL DEFAULT gen_random_uuid(),
    dob time with time zone DEFAULT now(),
    ${fieldsInModels}
    
    CONSTRAINT "${modelName}_pkey" PRIMARY KEY (id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public."${modelName}"
    OWNER to juhacaradmin;
-- Index: dobindex

-- DROP INDEX IF EXISTS public.dobindex;

-- CREATE INDEX IF NOT EXISTS dobindex
--    ON public."${modelName}" USING btree
--    (dob ASC NULLS LAST)
--    TABLESPACE pg_default;
 """;

  }

}
