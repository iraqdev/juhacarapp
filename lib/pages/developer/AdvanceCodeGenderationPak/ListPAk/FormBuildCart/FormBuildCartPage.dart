import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/model/generateMOd/modelTypeGenrate.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:popover/popover.dart';
import 'package:provider/provider.dart';
// import 'package:reflectable/mirrors.dart';
// import 'package:reflectable/reflectable.dart';
//
// const reflector = const Reflector();
//
// class Reflector extends Reflectable
// {
//   const Reflector() : super(
//     invokingCapability,
//     typingCapability,
//     reflectedTypeCapability,
//   );
// }
class FormBuildCart extends StatelessWidget {
  final GenerateMod generateMod;

  const FormBuildCart({Key? key  ,  required this.generateMod  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final promanageGenerateMod_Provider =  Provider.of<ManageGenerateMod_Provider>(context, listen: false);

    return Consumer<ManageGenerateMod_Provider>(
        builder: (context, cart, child) {
          return Container(
              height: generateMod.AddEdit==true?780:340,
              width: double.infinity,
              padding: EdgeInsets.all(defaultPadding),
              decoration: BoxDecoration(
                color: Styles.defaultBlueColor,
                borderRadius: const BorderRadius.all(Radius.circular(10)),
              ),
              child:
              Column(
                children: [
                  SizedBox(
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                    Row(children: [
                      Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                              generateMod.Level.toString() + "  "+
                              generateMod.id!
                                  .substring(generateMod.id!.length - 3)
                                  .toUpperCase()
                                  .toString(),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              softWrap: false),
                        ),
                      GestureDetector(
                        onTap: ()=>showPopover(context: context, bodyBuilder: (context) => MyMenuCodeProgItem(generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                        child: Icon(Icons.more_vert),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.all(8.0),
                      //   child: SizedBox(
                      //     width: 160,
                      //     child: ListView(children: [
                      //
                      //     ],),
                      //   ),
                      // ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:MyCheckboxWidget(field:'itParentForThisModel',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
                      ),
                    ],),
                        Row(children: [
                          IconButton(
                            onPressed: ()   async {


                              showDialog<void>(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text('Remove field'),
                                    content: const Text(
                                      'are your sure, Remove field?',
                                    ),
                                    actions: <Widget>[
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          textStyle: Theme.of(context).textTheme.labelLarge,
                                        ),
                                        child: const Text('No'),
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                      TextButton(
                                        style: TextButton.styleFrom(
                                          textStyle: Theme.of(context).textTheme.labelLarge,
                                        ),
                                        child: const Text('yes'),
                                        onPressed: () async {

                                          MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                          final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                                          bool f = await basicInfo.deleteDocFun(GenerateMod.staticNameCollection(),generateMod.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                                          if(f==true){
                                            promanageGenerateMod_Provider.deleteItemListGenerateModType(generateMod);
                                          }else{
                                            showSnackBar(
                                              context,
                                              'Model select is empty',
                                            );
                                          }
                                          Navigator.of(context).pop();
                                        },
                                      ),
                                    ],
                                  );
                                },
                              );





                            },
                            icon: Icon(Icons.remove),
                            color: Colors.blueGrey,
                          ),
                          IconButton(
                            onPressed: ()   async {

                              MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                              final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                              bool f = await basicInfo.updateDocFun(GenerateMod.staticNameCollection(),generateMod.id.toString(),generateMod.toJson(),myUsersApp_Provider.userApp.token.toString() ,context);
                              if(f==true){
                                promanageGenerateMod_Provider.UpdateDataBaseGenerateModByAllField(generateMod);
                              }else{
                                showSnackBar(
                                  context,
                                  'Model select is empty',
                                );
                              }


                            },
                            icon: Icon(Icons.edit,color: generateMod.hasChange==true?Colors.green:Colors.grey,),
                            color: Colors.blueGrey,
                          ),

                          IconButton(
                            onPressed: () => {
                              promanageGenerateMod_Provider.UpdateListGenerateModByAddEdit(generateMod)
                            },
                            icon: Icon(Icons.remove_red_eye_outlined),
                            color: Colors.blueGrey,
                          ),
                          IconButton(
                            onPressed: () => {
                              promanageGenerateMod_Provider.copyItemToOther(generateMod)
                            },
                            icon: Icon(Icons.copy),
                            color: Colors.yellow,
                          ),
                          IconButton(
                            onPressed: ()   async {




                              final ind = promanageGenerateMod_Provider.ListgenerateMod.indexWhere((element) => element.id == generateMod.id);
                              final indGenerateMod = promanageGenerateMod_Provider.ListgenerateMod.firstWhere((element) => element.id == generateMod.id);
                              print(indGenerateMod.NameVal.toString());

                              GenerateMod gen=  new GenerateMod.fromMapID('', promanageGenerateMod_Provider.CopyGenerateMod.toJson());
                              MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                              final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);


                              print(gen.NameVal.toString());
                              gen.Level = indGenerateMod.Level!+1;
                              gen.idTable = indGenerateMod.idTable;


                              String id =  await basicInfo.addAnyDocWithRetFun(GenerateMod.staticNameCollection(), promanageGenerateMod_Provider.CopyGenerateMod.toJson(),myUsersApp_Provider.userApp.token.toString(),[],context);

                              gen.id = id;

                              // gen.id = id;
                              // // gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length>0?promanageGenerateMod_Provider.ListgenerateMod.last.Level!+1:0;
                              // promanageGenerateMod_Provider.AddItemListGenerateModType(gen);






                              //
                              promanageGenerateMod_Provider.pasteItemListGenerateModType(ind,gen);
                            },
                            icon: Icon(Icons.paste),
                            color: Colors.lightBlue,
                          ),
                        ],)



                        //UpdateDataBaseGenerateModByAllField
                    ],),
                  ),
                  Divider(
                    height: 20,
                    thickness: 2,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 70,
                      width: double.infinity,
                      child:
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                              // height:60,
                                flex: 2,
                                child: MyCustomFormTextInput(field:'NameVal',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                          Expanded(
                            // height:60,

                              flex: 2,
                              child: Padding(
                                padding:  EdgeInsets.symmetric(horizontal: 8.0),
                                child: buildCompoLocalTypeModelField(context,'TypeValue',generateMod, promanageGenerateMod_Provider),
                              )),
                          Expanded(flex:2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: buildCompoLocalTypeModelField( context,'TypeValVaildation', generateMod,  promanageGenerateMod_Provider),
                              )),
                        ],),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: SizedBox(
                      height: 70,

                      width: double.infinity,
                      child:
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex:2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: buildCompoLocalTypeModelField(context, 'ObjectDynamic', generateMod,  promanageGenerateMod_Provider),
                              )),
                          Expanded(flex:2,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: buildCompoLocalTypeModelField(context, 'TypeSource', generateMod,  promanageGenerateMod_Provider),
                              )),
                          Expanded(
                            // height:60,
                              flex: 2,
                              child: MyCustomFormTextInput(field:'comment',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                          // Expanded(
                          //   // height:60,
                          //     flex: 2,
                          //     child: MyCustomFormTextInput(field:'defaultF',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),



                        ],),
                    ),
                  ),

                  SizedBox(
                    height: 70,

                    width: double.infinity,
                    child:
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [



                        Expanded(
                          // height:60,
                            flex: 2,
                            child: MyCustomFormTextInput(field:'forShowEnglish',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                        Expanded(
                          // height:60,
                            flex: 2,
                            child: MyCustomFormTextInput(field:'forShowArabic',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                        Expanded(
                          // height:60,
                            flex: 2,
                            child: MyCustomFormTextInput(field:'forShowKurdi',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),








                      ],),
                  ),

                  if(generateMod.AddEdit==true)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 50,

                        width: double.infinity,
                        child:
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [

                            Expanded(
                              // height:60,
                                flex: 6,
                                child: MyCustomFormTextInput(field:'ComBoxLocal',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),





                          ],),
                      ),
                    ),


                  if(generateMod.AddEdit==true)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 50,

                      width: double.infinity,
                      child:
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [

                          Expanded(flex:2,
                              child: MyCheckboxWidget(field:'HaveHierarchical',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                       //haveGroupLang
                          Expanded(
                            // height:60,
                              flex: 3,
                              child: MyCustomFormTextInput(field:'GroupHierarchical',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                          Expanded(
                            // height:60,
                              flex: 1,
                              child: MyCustomFormTextInput(field:'LevelHierarchical',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),

                        ],),
                    ),
                  ),

                  if(generateMod.AddEdit==true)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 50,

                        width: double.infinity,
                        child:
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [

                            Expanded(flex:2,
                                child: MyCheckboxWidget(field:'haveGroupLang',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                            //haveGroupLang
                            Expanded(
                              // height:60,
                                flex: 3,
                                child: MyCustomFormTextInput(field:'groupLangName',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                            Expanded(
                              // height:60,
                                flex: 1,
                                child: MyCustomFormTextInput(field:'CodeLAng',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),

                          ],),
                      ),
                    ),
                  //haveRang
                  if(generateMod.AddEdit==true)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 50,

                        width: double.infinity,
                        child:
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [






                            Expanded(flex:2,
                                child: MyCheckboxWidget(field:'haveRang',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),


                            Expanded(
                              // height:60,
                                flex: 3,
                                child: MyCustomFormTextInput(field:'ran1',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                            Expanded(
                              // height:60,
                                flex: 1,
                                child: MyCustomFormTextInput(field:'ran2',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),





                          ],),
                      ),
                    ),

                  if(generateMod.AddEdit==true && generateMod.itParentForThisModel==true)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: SizedBox(
                        height: 70,

                        width: double.infinity,
                        child:
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [


                            Expanded(
                              // height:60,
                                flex: 2,
                                child: MyCustomFormTextInput(field:'nameOfModelToFetchFromDataBaseToCompoBox',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                            Expanded(
                              // height:60,
                                flex: 2,
                                child: MyCustomFormTextInput(field:'nameOfFieldOFParentToShowInCompoBox',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),

                            Expanded(
                              // height:60,
                                flex: 2,
                                child: MyCustomFormTextInput(field:'pathOfModelToFetchFromDataBaseToCompoBox',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),


                          ],),
                      ),
                    ),

                  // if(generateMod.AddEdit==true)
                  //   Padding(
                  //     padding: const EdgeInsets.only(top: 8.0),
                  //     child: SizedBox(
                  //       height: 70,
                  //
                  //       width: double.infinity,
                  //       child:
                  //       Row(
                  //         crossAxisAlignment: CrossAxisAlignment.stretch,
                  //         children: [
                  //
                  //           Expanded(
                  //             // height:60,
                  //               flex: 2,
                  //               child: MyCustomFormTextInput(field:'comment',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                  //           Expanded(
                  //             // height:60,
                  //               flex: 2,
                  //               child: MyCustomFormTextInput(field:'defaultF',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider)),
                  //
                  //
                  //
                  //         ],),
                  //     ),
                  //   ),


                ],
              )
          );
        });
  }

  Widget MyMenuCodeProgItem({required GenerateMod generateMod, required ManageGenerateMod_Provider promanageGenerateMod_Provider}) {
    return SizedBox(
      height: 450,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MyCheckboxWidget(field:'forShow',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:MyCheckboxWidget(field:'forSort',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:MyCheckboxWidget(field:'ForEnter',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:MyCheckboxWidget(field:'NotRequired',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MyCheckboxWidget(field:'ForUpload',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MyCheckboxWidget(field:'ForSearch',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MyCheckboxWidget(field:'fromProperty',generateMod:generateMod, promanageGenerateMod_Provider:promanageGenerateMod_Provider),
          ),
          //fromProperty
        ],
      ),
    );
  }
}




Widget buildCompoLocalTypeModelField(BuildContext context, String  field,GenerateMod generateMod, ManageGenerateMod_Provider promanageGenerateMod_Provider  ) {
  // TODO 8: Wrap the Column with a FormField<bool>
  // ClassMirror classMirror = reflector.reflectType(GenerateMod);
  GeneralProvider_provider generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
  List<DropdownMenuItem<String>> getListItem(String  field){


    return   field=='TypeValue'?
    listTypeModel.map((TypeModel map) {
      return new DropdownMenuItem<String>(
        value: map.name,
        child:
        new Text(map.name, style: new TextStyle(color: Colors.black)),
      );
    }).toList()
        :
    field=='TypeSource'?
    listTypeSource.map((TypeModel map) {
      return new DropdownMenuItem<String>(
        value: map.name,
        child:
        new Text(map.name, style: new TextStyle(color: Colors.black)),
      );
    }).toList()
    :
    field=='ObjectDynamic'?
    generalProvider.LMainTableModel.map((MainTableModel map) {
      return new DropdownMenuItem<String>(
        value: map.NameClass.toString(),
        child:
        new Text(map.NameClass.toString(), style: new TextStyle(color: Colors.black)),
      );
    }).toList()
        :
    listTypeValidation.map((TypeModel map) {
      return new DropdownMenuItem<String>(
        value: map.name,
        child:
        new Text(map.name, style: new TextStyle(color: Colors.black)),
      );
    }).toList()

    ;
  }
  return InputDecorator(
    decoration:   InputDecoration(
      contentPadding: EdgeInsets.all(0.0),
      labelText: '$field\*',
      // errorText: '_errorText',
    ),
    // isEmpty: UserAppFormData.CountryOrganization == null,

    child: DropdownButtonHideUnderline(
      child:   DropdownButton<String>(
          isExpanded:true,
          hint:   Text("Select $field"),
          value:  generateMod.getDynVal(field).toString(),
          isDense: true,
          onChanged: (String? newValue) {
            generateMod.setDynVal(field,newValue) ;// generateMod.TypeValue = newValue;
            promanageGenerateMod_Provider.UpdateListGenerateModByAllField(field, generateMod);
          },
          items:getListItem(field)

      ),
    ),
  );
}
class MyCustomFormTextInput extends StatefulWidget {
  MyCustomFormTextInput(
      {Key? key,
        required this.field,
        required this.generateMod,
        required this.promanageGenerateMod_Provider})
      : super(key: key);
  final String field;
  final GenerateMod generateMod;
  final ManageGenerateMod_Provider promanageGenerateMod_Provider;

  @override
  _MyCustomFormTextInputState createState() => _MyCustomFormTextInputState();
}

class _MyCustomFormTextInputState extends State<MyCustomFormTextInput> {
  // Create a text controller and use it to retrieve the current value

  TextEditingController myController = TextEditingController();
  // TextEditingController myField = TextEditingController();


  @override
  void initState() {
    super.initState();

    myController.text = widget.generateMod.getDynVal(widget.field,).toString();
    myController.addListener(() {
      widget.generateMod.setDynVal(widget.field, myController.text)  ;
      widget.promanageGenerateMod_Provider.UpdateListGenerateModByAllField(widget.field,widget.generateMod);
    });
    // OnField();
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the widget tree.
    // This also removes the _printLatestValue listener.
    myController.dispose();
    super.dispose();
  }

  void _printLatestValue() {
    print('Second text field: ${myController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: TextField(
        controller: myController,
        // clearButtonMode: OverlayVisibilityMode.editing,
        // keyboardType: TextInputType.visiblePassword,
        style: TextStyle(fontSize: 20.0, color: Styles.defaultGreenColor),
        maxLines: 1,
        // onChanged: (String? cc) {
        //   generateMod.NameVal = passwordController.text;
        //   promanageGenerateMod_Provider.UpdateListGenerateModName(generateMod);
        // },
        // onSubmitted:  (value) {
        //   widget.generateMod.NameVal = passwordController.text;
        //   widget.promanageGenerateMod_Provider.UpdateListGenerateModName(generateMod);
        // },
        // onEditingComplete: () {
        //   widget.generateMod.NameVal = passwordController.text;
        //   promanageGenerateMod_Provider.UpdateListGenerateModName(generateMod);
        // },
        decoration: InputDecoration(
          hintText: widget.field,
          hintStyle: TextStyle(fontSize: 20.0, color: Styles.defaultGreyColor),
          // suffixIcon: InkWell(
          //   onTap: () {
          //     generateMod.NameVal = passwordController.text;
          //     promanageGenerateMod_Provider.UpdateListGenerateModName(
          //         generateMod);
          //   },
          //   child: Icon(
          //     Icons.edit,
          //     color: Styles.defaultLightGreyColor,
          //   ),
          // ),
          filled: true,
          fillColor: Styles.defaultDarkWhiteColor,
          labelStyle: TextStyle(fontSize: 12),
          contentPadding: EdgeInsets.only(left: 30),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Styles.defaultGreyColor.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Styles.defaultGreyColor.withOpacity(0.2),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}

class MyCheckboxWidget extends StatefulWidget {
  const MyCheckboxWidget({Key? key,

    required this.field,
    required this.generateMod,
    required this.promanageGenerateMod_Provider})
      : super(key: key);
  final String field;
  final GenerateMod generateMod;
  final ManageGenerateMod_Provider promanageGenerateMod_Provider;

  @override
  State<MyCheckboxWidget> createState() => _MyCheckboxWidgetState();
}

class _MyCheckboxWidgetState extends State<MyCheckboxWidget> {


  @override
  Widget build(BuildContext context) {
    return
      Row(
        children: <Widget>[
          SizedBox(width: 10), //SizedBox
          /** Checkbox Widget **/
          Checkbox(
            value: widget.generateMod.getDynVal(widget.field) ,//timeDilation != 1.0,
            onChanged: (bool? value) {
              setState(() {
                widget.generateMod.setDynVal(widget.field,value) ;// timeDilation = value! ? 10.0 : 1.0;
                widget.promanageGenerateMod_Provider.UpdateListGenerateModByAllField(widget.field,widget.generateMod);

              });

            },
            // secondary: const Icon(Icons.hourglass_empty),
          ),
          SizedBox(
            width: 10,
          ),
          Text(widget.field.toString(),
            style: TextStyle(fontSize: 17.0),
          ), //Text
      //Checkbox
        ], //<Widget>[]
      )
     ;
  }
}