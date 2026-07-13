import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:flutter/material.dart'; 
import 'package:juhacar/model/generateMOd/generateMOd.dart'; 
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/provider/dataBaseProvider.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';

class LoadAPropertylistModel extends StatefulWidget {
  const LoadAPropertylistModel({Key? key}) : super(key: key);

  @override
  _LoadAPropertylistModelState createState() => _LoadAPropertylistModelState();
}

class _LoadAPropertylistModelState extends State<LoadAPropertylistModel> {
  late ATitlePropertyForAllAppModel ATitlePropertyForAllAppModelFormData; // = new OrganizationModel('','','','','','',null);

  bool beginSave = false;
  List<SearchDynModel>? textExpr =  [];
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
    String  token = '';
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
    token = myUsersApp_Provider.userApp.token.toString();


    getDataATitlePropertyForAllAppModelDropDwon();

    this.ATitlePropertyForAllAppModelFormData = new ATitlePropertyForAllAppModel.fromMapID('select', ATitlePropertyForAllAppModel.staticToJsonID()); //provider.mainTableModel;
    // AddEditMode = provider.viewMainAddEdit;

    ATitlePropertyForAllAppModelFormData.id = 'select';
    ATitlePropertyForAllAppModelFormData.ATitlePropertyValAr = 'select';
  }

  bool beginLoad = false;
  int countDoc =0;
  int countpage=0;
  int limit = 200;


  //load main table
  Future getDataATitlePropertyForAllAppModelDropDwon() async {
    print('getDataATitlePropertyForAllAppModelDropDwon');
    try{

      setState(() {
        beginSave=true;
      });
      final mres = await dataBaseProvider().getATitlePropertyForAllAppModelServiceFutureListDynSerch('\"Index\" ASC', 0, 200, '', null, token);
      List<ATitlePropertyForAllAppModel>? LATitlePropertyForAllAppModelF = mres["lu"];

      print(LATitlePropertyForAllAppModelF!.length);
      countDoc = mres["countDocs"];
      int tmp = countDoc % limit > 0 ? 1 : 0;
      countpage = (countDoc ~/ limit) + tmp;
      // if(  lMainStockItemsF!=null && lMainStockItemsF.isNotEmpty){
      LATitlePropertyForAllAppModel = LATitlePropertyForAllAppModelF;
      beginSave = false;
      setState(() {

      });




      if (LATitlePropertyForAllAppModel != null && LATitlePropertyForAllAppModel!.isNotEmpty) {
        LATitlePropertyForAllAppModel!.sort((a, b) {
          return a.Index!.compareTo(b.Index!);
        });
        buildLATitlePropertyForAllAppModelDropDownMenuItem();
      }
      setState(() {

      });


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
  List<ATitlePropertyForAllAppModel>? LATitlePropertyForAllAppModel;
  List<DropdownMenuItem<ATitlePropertyForAllAppModel>> LATitlePropertyForAllAppModelDropDownMenuItem = [];
  buildLATitlePropertyForAllAppModelDropDownMenuItem() {
    LATitlePropertyForAllAppModelDropDownMenuItem.clear();
    if (LATitlePropertyForAllAppModel != null && LATitlePropertyForAllAppModel!.isNotEmpty) {
      ATitlePropertyForAllAppModel pm = new ATitlePropertyForAllAppModel.fromMapID(  'select', ATitlePropertyForAllAppModel.staticToJsonID());
      pm.id = 'select';
      pm.ATitlePropertyValAr = 'select';

      LATitlePropertyForAllAppModel!.insert(0,pm);
      LATitlePropertyForAllAppModel!.forEach((element) {
        DropdownMenuItem<ATitlePropertyForAllAppModel> fdpm =
            new DropdownMenuItem<ATitlePropertyForAllAppModel>(
              value: element,
              child:
                  
              Row(
                children:[
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //   child: Icon(Icons.error, size: 32,),
                // ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 40,
                    child: CircleAvatar(
                      backgroundColor: Colors.grey,
                      radius: 39,
                      backgroundImage: element
                          .ATitlePropertyLogo !=
                          null
                          ?
                      Image.network(
                        '${firebaseUploadPublicUrl(element.ATitlePropertyLogo!['filename'].toString())}',
                        loadingBuilder: (BuildContext context, Widget child,   ImageChunkEvent? loadingProgress) {
                                                                if (loadingProgress == null) {
                                                                  return child;
                                                                }
                                                                return Center(
                                                                  child: CircularProgressIndicator(
                                                                    value: loadingProgress.expectedTotalBytes !=null ?
                                                                    loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! : null,
                                                                  ),
                                                                );
                                                              },
                       errorBuilder: (context, exception, stackTrack) => Icon(Icons.error, size: 32,),

                        fit: BoxFit.fitHeight,
                        height: 30,
                        width: 30,
                        // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                        headers: {
                          'Content-Type':
                          'application/json; charset=UTF-8',
                          'x-auth-token': myUsersApp_Provider
                              .userApp.token
                              .toString(),
                        },
                      ).image
                          : Image.asset("assets/icons/gallery.png").image,
                    ),
                  ),
                ),
                  Text(element.ATitlePropertyValAr.toString(), style: new TextStyle(color: Colors.black))
                ]
                ,)
              ,
        );
        LATitlePropertyForAllAppModelDropDownMenuItem.add(fdpm);
      });
      setState(() {});
    }
  }







  List<GenerateMod>? LGenerateMod;
  Future reloadProertyOfTable(ATitlePropertyForAllAppModel aTitlePropertyForAllAppModel) async {

    final provider = Provider.of<ManageGenerateMod_Provider>(context, listen: false);
    // provider.clearAllValueGenerateMod();
    // provider.setATitlePropertyForAllAppModel(aTitlePropertyForAllAppModel);
    // provider.setATitlePropertyValAr(aTitlePropertyForAllAppModel.ATitlePropertyValAr.toString());

    try {
      print('getDataATitlePropertyForAllAppModelDropDwon');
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
    final promanageGenerateMod_Provider =  Provider.of<ManageGenerateMod_Provider>(context, listen: false);

    return Form(
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode:
            AutovalidateMode.onUserInteraction, // <-- Add this line
        key: _key, //
        child: SizedBox(
            width: 400,
            height: 150,
            child: Column(
              children: [ 
                Row(
                  children: [
                    IconButton(
                      onPressed: () async {
                        getDataATitlePropertyForAllAppModelDropDwon();
                      },
                      icon: Icon(Icons.refresh),
                    ),
                    Expanded(child: beginSave==true?SizedBox(height: 40,width: 40,child: Image.asset("assets/loader.gif"),) :_buildListATitlePropertyForAllAppModel),
                  ],
                ),
                Row(
                  children: [

                    Padding(
                      padding: const EdgeInsets.all( 8.0),
                      child: SizedBox(
                        width: 350,
                        child: ElevatedButton.icon(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: defaultPadding * 1.5,
                              vertical: defaultPadding /
                                  (Responsive.isMobile(context) ? 2 : 1),
                            ),
                          ),
                          onPressed: () async {


                            if(ATitlePropertyForAllAppModelFormData.id.toString()!= 'select'){
                              if(promanageGenerateMod_Provider.mainTableModel.id!.isNotEmpty){
                                GenerateMod gen=  new GenerateMod.fromMapID('', GenerateMod.staticToJsonID());

                                gen.idTable=promanageGenerateMod_Provider.mainTableModel.id;



                                MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                                final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                                gen.forShow=true;
                                gen.ForEnter=true;
                                gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length;


                                gen.NameVal = ATitlePropertyForAllAppModelFormData.ATitlePropertyDeclareName;
                                gen.forShowEnglish = ATitlePropertyForAllAppModelFormData.ATitlePropertyValEn;
                                gen.forShowArabic = ATitlePropertyForAllAppModelFormData.ATitlePropertyValAr;
                                gen.forShowKurdi=ATitlePropertyForAllAppModelFormData.ATitlePropertyValKr;
                                gen.TypeValue =ATitlePropertyForAllAppModelFormData.ATitlePropertyTypeValue;
                                gen.TypeValVaildation = ATitlePropertyForAllAppModelFormData.ATitlePropertyTypeInput;
                                gen.TypeFiltterVaildation=ATitlePropertyForAllAppModelFormData.ATitlePropertyTypeFillter;
                                String id =  await basicInfo.addAnyDocWithRetFun(GenerateMod.staticNameCollection(), gen.toJson(),myUsersApp_Provider.userApp.token.toString(),[],context);


                                gen.id = id;
                                // gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length>0?promanageGenerateMod_Provider.ListgenerateMod.last.Level!+1:0;
                                promanageGenerateMod_Provider.AddItemListGenerateModType(gen);

                              }else{
                                showSnackBar(
                                  context,
                                  'Model select is empty',
                                );
                              }
                            }else{
                              showSnackBar(
                                context,
                                'Property select is empty',
                              );
                            }

                            

                          },
                          icon: Icon(Icons.add),
                          label: Text("Copy Paste Property"),
                        ),
                      ),
                    ),
                    
                    // IconButton(
                    //   onPressed: () => {
                    //     promanageGenerateMod_Provider.copyItemToOther(generateMod)
                    //   },
                    //   icon: Icon(Icons.copy),
                    //   color: Colors.yellow,
                    // ),
                    // IconButton(
                    //   onPressed: ()   async {
                    //
                    //
                    //
                    //
                    //     final ind = promanageGenerateMod_Provider.ListgenerateMod.indexWhere((element) => element.id == generateMod.id);
                    //     final indGenerateMod = promanageGenerateMod_Provider.ListgenerateMod.firstWhere((element) => element.id == generateMod.id);
                    //     print(indGenerateMod.NameVal.toString());
                    //
                    //     GenerateMod gen=  new GenerateMod.fromMapID('', promanageGenerateMod_Provider.CopyGenerateMod.toJson());
                    //     MDbBasicInfoFun basicInfo = new  MDbBasicInfoFun();
                    //     final myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
                    //
                    //
                    //     print(gen.NameVal.toString());
                    //     gen.Level = indGenerateMod.Level!+1;
                    //     gen.idTable = indGenerateMod.idTable;
                    //
                    //
                    //     String id =  await basicInfo.addAnyDocWithRetFun(GenerateMod.staticNameCollection(), promanageGenerateMod_Provider.CopyGenerateMod.toJson(),myUsersApp_Provider.userApp.token.toString(),[],context);
                    //
                    //     gen.id = id;
                    //
                    //     // gen.id = id;
                    //     // // gen.Level = promanageGenerateMod_Provider.ListgenerateMod.length>0?promanageGenerateMod_Provider.ListgenerateMod.last.Level!+1:0;
                    //     // promanageGenerateMod_Provider.AddItemListGenerateModType(gen);
                    //
                    //
                    //
                    //
                    //
                    //
                    //     //
                    //     promanageGenerateMod_Provider.pasteItemListGenerateModType(ind,gen);
                    //   },
                    //   icon: Icon(Icons.paste),
                    //   color: Colors.lightBlue,
                    // ),
                  ],
                ),
                // Padding(
                //     padding: const EdgeInsets.symmetric(
                //         vertical: 8.0, horizontal: 2),
                //     child: beginSave == true
                //         ?SizedBox(width: 50,child: Center(child: CircularProgressIndicator()),)
                //         : rowAction()),
              ],
            )));
  }

  String getStringID(String? cimalineID) {
    if (cimalineID == null || cimalineID.isEmpty) return 'select';
    return cimalineID;
  }

  TextEditingController myController1 = TextEditingController();
  TextEditingController myController2 = TextEditingController();
  Widget get _buildListATitlePropertyForAllAppModel {
    // TODO 8: Wrap the Column with a FormField<bool>
    return LATitlePropertyForAllAppModel == null || LATitlePropertyForAllAppModel!.isEmpty
        ? CircularProgressIndicator()
        : FormField<ATitlePropertyForAllAppModel>(
            // 1
            initialValue: LATitlePropertyForAllAppModel!.firstWhere((element) =>
                element.id == getStringID(ATitlePropertyForAllAppModelFormData.id)),
            onSaved: (ATitlePropertyForAllAppModel? val) =>
                ATitlePropertyForAllAppModelFormData.id = val!.id,
            builder: (FormFieldState<ATitlePropertyForAllAppModel> state) {
              // 2
              return Column(
                children: <Widget>[
                  new InputDecorator(
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(0.0),
                      labelText: 'Model List*',
                        enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white))
                      // errorText: '_errorText',
                    ),
                    // isEmpty: UserAppFormData.CountryOrganization == null,

                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<ATitlePropertyForAllAppModel>(
                        // itemHeight: 60,
                        isExpanded: true,
                        underline: SizedBox(),
                        hint: Text("Select Prod.Comp."),
                        value: LATitlePropertyForAllAppModel!.firstWhere((element) =>
                            element.id ==
                            getStringID(ATitlePropertyForAllAppModelFormData.id)),
                        isDense: true,
                        onChanged: (ATitlePropertyForAllAppModel? newValue) {
                          setState(() {
                            ATitlePropertyForAllAppModelFormData = ATitlePropertyForAllAppModel.fromMapID('', ATitlePropertyForAllAppModel.staticToJsonID());

                            ATitlePropertyForAllAppModelFormData = ATitlePropertyForAllAppModel.fromMapID( newValue!.id, newValue.toJson());




                          });
                          setState(() {});
                          state.didChange(newValue);
                        },
                        items: LATitlePropertyForAllAppModelDropDownMenuItem,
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

  String? _validateDropDownObject(ATitlePropertyForAllAppModel? prod) {
    if (prod == null) return 'املئ الحقل null';

    if (prod.ATitlePropertyValAr == 'select')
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
                        ATitlePropertyForAllAppModelFormData.ATitlePropertyValAr = val.toString(),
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
                        ATitlePropertyForAllAppModelFormData.ATitlePropertyValAr = val.toString(),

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
  late ATitlePropertyForAllAppModel
  ATitlePropertyForAllAppModelFormData;
 */
    final myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    await basicInfoFun.updateDocFun(
        ATitlePropertyForAllAppModel.staticNameCollection(),
        ATitlePropertyForAllAppModelFormData.id.toString(),
        ATitlePropertyForAllAppModelFormData.toJson(),
        myUsersApp_Provider.userApp.token.toString(),
        context);

    setState(() {
      beginSave = false;
    });

    // }
  }
}
