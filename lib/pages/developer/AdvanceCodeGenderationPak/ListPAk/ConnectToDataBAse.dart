import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/model/generateMOd/MainTableModel.dart';
import 'package:juhacar/model/generateMOd/generateMOd.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:provider/provider.dart';

class ConttectToDaTaBase extends StatefulWidget {
  const ConttectToDaTaBase({Key? key}) : super(key: key);

  @override
  _ConttectToDaTaBaseState createState() => _ConttectToDaTaBaseState();
}

class _ConttectToDaTaBaseState extends State<ConttectToDaTaBase> {


  late MainTableModel MainTableModelFormData; // = new OrganizationModel('','','','','','',null);
  int AddEditMode = 0;
  bool isNotHaveImage = false;
  var task;
  bool beginSave = false;
  List<SearchDynModel>? textExpr =  [];
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
    String  token = '';
  late GeneralProvider_provider generalProvider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider     =  Provider.of<GeneralProvider_provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();


    getDataMainTableModelDropDwon();

    this.MainTableModelFormData = new MainTableModel.fromMapID('select', MainTableModel.staticToJsonID()); //provider.mainTableModel;
    // AddEditMode = provider.viewMainAddEdit;

    MainTableModelFormData.id = 'select';
    MainTableModelFormData.NameClass = 'select';
  }

  bool beginLoad = false;
  int countDoc =0;
  int countpage=0;
  int limit = 200;


  //load main table
  Future getDataMainTableModelDropDwon() async {
    try{

      setState(() {
        beginSave=true;
      });
      final mres = await dataBaseProvider().getMainTableModelServiceFutureListDynSerch('index ASC', 0, 200, '', null, token);
      List<MainTableModel>? LMainTableModelF = mres["lu"];

      setState(() {
        print(LMainTableModelF!.length);
        countDoc = mres["countDocs"];
        int tmp = countDoc % limit > 0 ? 1 : 0;
        countpage = (countDoc ~/ limit) + tmp;
        // if(  lMainStockItemsF!=null && lMainStockItemsF.isNotEmpty){
        LMainTableModel = LMainTableModelF;
        beginSave = false;
      });




      if (LMainTableModel != null && LMainTableModel!.isNotEmpty) {
        LMainTableModel!.sort((a, b) {
          return a.NameClass!.compareTo(b.NameClass!);
        });
        buildLMainTableModelDropDownMenuItem();
      }



    }catch(exp){
      setState(() {
        beginSave=false;
      });
      showSnackBar(
        context,
        'حصل خطاء في التحميل',
      );
    }

  }
  List<MainTableModel>? LMainTableModel;
  List<DropdownMenuItem<MainTableModel>> LMainTableModelDropDownMenuItem = [];
  buildLMainTableModelDropDownMenuItem() {
    LMainTableModelDropDownMenuItem.clear();
    if (LMainTableModel != null && LMainTableModel!.isNotEmpty) {
      MainTableModel pm = new MainTableModel.fromMapID(
          'select', MainTableModel.staticToJsonID());
      pm.id = 'select';
      pm.NameClass = 'select';

      LMainTableModel!.insert(0, pm);
      LMainTableModel!.forEach((element) {
        DropdownMenuItem<MainTableModel> fdpm =
            new DropdownMenuItem<MainTableModel>(
          value: element,
          child: new Text(element.NameClass.toString(),
              style: new TextStyle(color: Colors.black)),
        );

        LMainTableModelDropDownMenuItem.add(fdpm);
      });
      setState(() {});

       try{
         generalProvider.setLMainTableModel(LMainTableModel!);
       }catch(exp){
         print(exp);
       }

    }
  }







  List<GenerateMod>? LGenerateMod;
  Future reloadProertyOfTable(MainTableModel mainTableModel) async {

    final provider = Provider.of<ManageGenerateMod_Provider>(context, listen: false);
    provider.clearAllValueGenerateMod();
    provider.setMainTabModle(mainTableModel);
    provider.setNameClass(mainTableModel.NameClass.toString());

    try {
      setState(() {
        beginSave=true;
      });
      final mres = await dataBaseProvider().getGenerateModServiceFutureListDynSerch('\"Level\" ASC ', 0, 200, '', textExpr, token);
      List<GenerateMod>? LGenerateModF = mres["lu"];

      setState(() {
        print(LGenerateModF!.length);
        LGenerateMod = LGenerateModF;
        beginSave = false;
      });
      if (LGenerateMod != null) {
        LGenerateMod!.sort((a, b) {
          return a.Level!.compareTo(b.Level!);
        });
        LGenerateMod!.forEach((element) {
          provider.fetchFromDataBaseToListGenerateMod(element);
        });
      }else{
        provider.clearAllValueGenerateMod();
      }
    }catch(exp){
      setState(() {
        beginSave=false;
      });
      showSnackBar(
        context,
        'حصل خطاء في التحميل',
      );
    }










  }

  @override
  Widget build(BuildContext context) {
    return Form(
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode:
            AutovalidateMode.onUserInteraction, // <-- Add this line
        key: _key, //
        child: SizedBox(
            width: 400,
            height: 100,
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () async {
                        getDataMainTableModelDropDwon();
                      },
                      icon: Icon(Icons.refresh),
                    ),
                    Expanded(child: beginSave==true?SizedBox(height: 40,width: 40,child: Image.asset("assets/loader.gif"),) :_buildListMainModel),
                    IconButton(
                      onPressed: () async {
                        DeleteModelSelect(context);
                      },
                      icon: Icon(Icons.delete_forever),
                    ),
                  ],
                ),

                // Padding(
                //   padding:
                //       const EdgeInsets.symmetric(vertical: 8.0, horizontal: 2),
                //   child: _buildFieldInClassField,
                // ),
                // Padding(
                //   padding:
                //       const EdgeInsets.symmetric(vertical: 0, horizontal: 2),
                //   child: _buildPathOfClassField,
                // ),
                // Padding(
                //     padding: const EdgeInsets.symmetric(
                //         vertical: 8.0, horizontal: 2),
                //     child: beginSave == true
                //         ?SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
                //         : rowAction()),

                // MypathOfModelForm()
              ],
            )));
  }


  Future<void> DeleteModelSelect(BuildContext context) {
    //newValue.id
    //MainTableModel
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Basic dialog title'),
          content: const Text(
            'A dialog is a type of modal window that\n'
                'appears in front of app content to\n'
                'provide critical information, or prompt\n'
                'for a decision to be made.',
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Cancel'),
              onPressed: () {

                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Delete'),
              onPressed: () async {

                if(MainTableModelFormData.id!.isNotEmpty && MainTableModelFormData.id != 'select'){
                  MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                  final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                  bool f = await basicInfo.deleteDocFun(MainTableModel.staticNameCollection(),MainTableModelFormData.id.toString(),myUsersApp_Provider.userApp.token.toString(),[],context);
                if(f==true){
                  // List<MainTableModel>? LMainTableModel;
                  // List<DropdownMenuItem<MainTableModel>> LMainTableModelDropDownMenuItem = [];
                  LMainTableModel!.removeWhere((element) => element.id.toString() == MainTableModelFormData.id.toString());
                  LMainTableModelDropDownMenuItem.removeWhere((element) => element.value!.id.toString() == MainTableModelFormData.id.toString());
                  MainTableModelFormData.id = 'select';

                  setState(() {

                  });


                }else{
                showSnackBar(
                context,
                'Model select is empty',
                );
                }
                }



                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  String getStringID(String? cimalineID) {
    if (cimalineID == null || cimalineID.isEmpty) return 'select';
    return cimalineID;
  }

  TextEditingController myController1 = TextEditingController();
  TextEditingController myController2 = TextEditingController();
  Widget get _buildListMainModel {
    // TODO 8: Wrap the Column with a FormField<bool>
    return LMainTableModel == null || LMainTableModel!.isEmpty
        ? CircularProgressIndicator()
        : FormField<MainTableModel>(
            // 1
            initialValue: LMainTableModel!.firstWhere((element) =>
                element.id == getStringID(MainTableModelFormData.id)),
            onSaved: (MainTableModel? val) =>
                MainTableModelFormData.id = val!.id,
            builder: (FormFieldState<MainTableModel> state) {
              // 2
              return Column(
                children: <Widget>[
                  new InputDecorator(
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Model List*',
                      // errorText: '_errorText',
                    ),
                    // isEmpty: UserAppFormData.CountryOrganization == null,

                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<MainTableModel>(
                        isExpanded: true,
                        hint: Text("Select Prod.Comp."),
                        value: LMainTableModel!.firstWhere((element) =>
                            element.id ==
                            getStringID(MainTableModelFormData.id)),
                        isDense: true,
                        onChanged: (MainTableModel? newValue) {
                          setState(() {
                            MainTableModelFormData = MainTableModel.fromMapID(
                                '', MainTableModel.staticToJsonID());

                            MainTableModelFormData = MainTableModel.fromMapID(
                                newValue!.id, newValue.toJson());
                            print(MainTableModelFormData.NameClass);
                            print(MainTableModelFormData.FieldInClass);
                            myController1.text =
                                MainTableModelFormData.FieldInClass.toString();
                            myController2.text =
                                MainTableModelFormData.PathOfClass.toString();
                            print(MainTableModelFormData.PathOfClass);


                            SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
                            reloadProertyOfTable(newValue);
                          });
                          setState(() {});
                          state.didChange(newValue);
                        },
                        items: LMainTableModelDropDownMenuItem,
                      ),
                    ),
                  ),
                  if (state.isValid == false)
                    Text(
                      '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                      style: TextStyle(color: Colors.redAccent),
                    )
                ],
              );
            },
            // 7
            validator:
                _validateDropDownObject //(val) => _validateDropDown(val),
            );
  }
  Widget get _buildListAPropertyModel {
    // TODO 8: Wrap the Column with a FormField<bool>
    return LMainTableModel == null || LMainTableModel!.isEmpty
        ? CircularProgressIndicator()
        : FormField<MainTableModel>(
      // 1
        initialValue: LMainTableModel!.firstWhere((element) =>
        element.id == getStringID(MainTableModelFormData.id)),
        onSaved: (MainTableModel? val) =>
        MainTableModelFormData.id = val!.id,
        builder: (FormFieldState<MainTableModel> state) {
          // 2
          return Column(
            children: <Widget>[
              new InputDecorator(
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(0.0),
                  labelText: 'Model List*',
                  // errorText: '_errorText',
                ),
                // isEmpty: UserAppFormData.CountryOrganization == null,

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<MainTableModel>(
                    isExpanded: true,
                    hint: Text("Select Prod.Comp."),
                    value: LMainTableModel!.firstWhere((element) =>
                    element.id ==
                        getStringID(MainTableModelFormData.id)),
                    isDense: true,
                    onChanged: (MainTableModel? newValue) {
                      setState(() {
                        MainTableModelFormData = MainTableModel.fromMapID(
                            '', MainTableModel.staticToJsonID());

                        MainTableModelFormData = MainTableModel.fromMapID(
                            newValue!.id, newValue.toJson());
                        print(MainTableModelFormData.NameClass);
                        print(MainTableModelFormData.FieldInClass);
                        myController1.text =
                            MainTableModelFormData.FieldInClass.toString();
                        myController2.text =
                            MainTableModelFormData.PathOfClass.toString();
                        print(MainTableModelFormData.PathOfClass);


                        SearchDynModel sdm =   addToTextExpr(
                          nameF: GenerateMod.staticParintID(),
                          typeF: 'string',
                          haveRange: false,
                          opr1: '=',
                          valueF1: newValue.id.toString(),
                          opr2: '',
                          valueF2: '',
                        );
                        setState(() {
                          textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                          textExpr!.add(sdm);
                        });
                        reloadProertyOfTable(newValue);
                      });
                      setState(() {});
                      state.didChange(newValue);
                    },
                    items: LMainTableModelDropDownMenuItem,
                  ),
                ),
              ),
              if (state.isValid == false)
                Text(
                  '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
                  style: TextStyle(color: Colors.redAccent),
                )
            ],
          );
        },
        // 7
        validator:
        _validateDropDownObject //(val) => _validateDropDown(val),
    );
  }
  // Valid if we get a well-formed and non-empty email address
  String? _validateName(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }

  //^(http:\/\/www\.|https:\/\/www\.|http:\/\/|https:\/\/)[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,5}(:[0-9]{1,5})?(\/.*)?$
  // Valid if we get a well-formed and non-empty email address
  String? _validateEMAIL(String? emil) {
    // Add the following line to set focus to the email field
    RegExp regex = RegExp(
        r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
    // // Add the following line to set focus to the email field
    // if (email!.isEmpty || !regex.hasMatch(email));
    // 2
    if (emil!.isEmpty)
      return 'املئ الحقل';
    else if (!regex.hasMatch(emil))
      return "That doesn't look like an email address";
    else
      // 4
      return null;
  }

  String? _validateMobile(String? emil) {
    // Add the following line to set focus to the email field
    RegExp regex = RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');
    // // Add the following line to set focus to the email field
    // if (email!.isEmpty || !regex.hasMatch(email));
    // 2
    if (emil!.isEmpty)
      return 'املئ الحقل';
    else if (!regex.hasMatch(emil))
      return "Please enter valid mobile number";
    else
      return null;
  }

  String? _validateDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }

  String? _validateDropDownObject(MainTableModel? prod) {
    if (prod == null) return 'املئ الحقل null';

    if (prod.NameClass == 'select')
      return 'املئ الحقل select';
    // else if (Name.isEmpty)
    //   return 'املئ الحقل';
    else
      // 4
      return null;
  }

  Widget get _buildFieldInClassField {
    return Container(
        width: 400,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: SizedBox(
                  width: 120,
                  child: Text(
                    "Field In Class :",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox(
                  height: 45,
                  width: 260,
                  child: TextFormField(
                    controller: myController1,

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) =>
                        MainTableModelFormData.FieldInClass = val.toString(),
                    // validator: _validateFieldInClass,
                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  Widget get _buildPathOfClassField {
    return Container(
        width: 400,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: SizedBox(
                  width: 120,
                  child: Text(
                    "Path Of Class :",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox(
                  height: 45,
                  width: 260,
                  child: TextFormField(
                    controller: myController2,

                    // autovalidateMode: AutovalidateMode.always,
                    // TODO 4: Change to a TextFormField
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blueGrey.shade50,
                      labelStyle: TextStyle(fontSize: 12),
                      contentPadding: EdgeInsets.only(left: 9),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blueGrey.shade50),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    // TODO 5: Add onSaved and validator methods
                    onSaved: (String? val) =>
                        MainTableModelFormData.PathOfClass = val.toString(),

                    keyboardType: TextInputType.text,
                    // TODO 9: Add autofocus
                    // autofocus: true,
                    // TODO 10: Add a focusNode
                    // focusNode: _nameFocusNode,
                  ),
                )),
          ],
        ));
  }

  // Valid if we get a well-formed and non-empty email address

  Widget rowAction() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      Padding(
        padding: const EdgeInsets.all(4.0),
        child: ActionWid("Save", 1),
      ),
    ]);
  }

  bool flag = false;

  Widget ActionWid(String title, int doCancel) {
    return Container(
      width: 380,
      height: 60,
      // margin: EdgeInsets.only(top: defaultPadding),
      // padding: EdgeInsets.all(defaultPadding),
      // decoration:BoxDecoration(
      //   border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
      //   borderRadius: const BorderRadius.all(
      //     Radius.circular(defaultPadding),
      //   ),
      //
      // ),

      child: ElevatedButton(
        onPressed: () {
          gotoAction(doCancel);
        },
        child: Text(title),
        style: ElevatedButton.styleFrom(
          backgroundColor: doCancel == 1
              ? flag
                  ? Colors.greenAccent
                  : Colors.green
              : flag
                  ? Colors.redAccent
                  : Colors.red, // This is what you need!
        ),
      ),
    );
  }

  Future gotoAction(int doCancel) async {
    setState(() {
      flag = !flag;
    });

    _doRegister();
  }

  MDbBasicInfoFun basicInfoFun = new MDbBasicInfoFun();
  Future _doRegister() async {
    // final provider = Provider.of<GeneralProvider_provider>(context,listen: false);
    // ClsDepartmentModel clsDepartmentModelToAddFromUpload = provider.clsDepartmentModel;
    // setState(() {
    //   AddEditMode==2?isNotHaveImage =  false: isNotHaveImage =  clsDepartmentModelToAddFromUpload.datatoUpload != null ? false : true;
    // });
    //
    //
    //
    //
    // if (_key.currentState!.validate()
    //
    //     && !isNotHaveImage
    //
    // ) {

    _key.currentState!.save();

    setState(() {
      beginSave = true;
    });
    print('beginEdit');
/*
  late MainTableModel
  MainTableModelFormData;
 */
    final myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    await basicInfoFun.updateDocFun(
        MainTableModel.staticNameCollection(),
        MainTableModelFormData.id.toString(),
        MainTableModelFormData.toJson(),
        myUsersApp_Provider.userApp.token.toString(),
        context);

    setState(() {
      beginSave = false;
    });

    // }
  }

  
}
