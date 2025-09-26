import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class EditMyInfo extends StatefulWidget {
  final String fieldForEdit;
  const EditMyInfo({Key? key, required this.fieldForEdit}) : super(key: key);

  @override
  _EditMyInfoState createState() => _EditMyInfoState();
}

class _EditMyInfoState extends State<EditMyInfo> {
  late UserApp
      UserAppFormData; // = new OrganizationModel('','','','','','',null);

  int AddEditMode = 0;
  bool isNotHaveImage = false;
  var task;
  bool beginSave = false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
  String token = "";
  bool loadf = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  late SocketService socketService;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    loadf = false;
    token = myUsersApp_Provider.userApp.token.toString();
    // final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);

    this.UserAppFormData = myUsersApp_Provider.userApp; //provider.userApp;
    AddEditMode = 2; //provider.viewMainAddEdit;
    // getDataMinistryModelItemDropDwon();
    // getDataInstitutionsModelItemDropDwon();
    // getDataBranchModelItemDropDwon();

    //
    // if (AddEditMode == 1) {
    //
    //   UserAppFormData.idMinistryModel = 'select';
    //   UserAppFormData.idInstitutionsModel = 'select';
    //   UserAppFormData.idBranchModel = 'select';
    // }
    // UserAppFormData.role==null||  UserAppFormData.role!.isEmpty ? UserAppFormData.role = 'select':UserAppFormData.role = UserAppFormData.role;
    UserAppFormData.RegionCode = UserAppFormData.RegionCode == null ||
            UserAppFormData.RegionCode!.isEmpty
        ? 'select'
        : UserAppFormData.RegionCode;
    UserAppFormData.GenderUser = UserAppFormData.GenderUser == null ||
            UserAppFormData.GenderUser!.isEmpty
        ? 'select'
        : UserAppFormData.GenderUser;
    UserAppFormData.LangApp =
        UserAppFormData.LangApp == null || UserAppFormData.LangApp!.isEmpty
            ? 'select'
            : UserAppFormData.LangApp;
    socketService = Provider.of<SocketService>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      // <-- Add this widget. (Don't forget to close it!)
      autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
      key: _key, // <-- Add this line
      child: Container(
        alignment: Alignment.center,
        child: Column(
          children: <Widget>[
            getWidBySwitch(widget.fieldForEdit),

            //_buildidBranchModelField
            SizedBox(height: defaultPadding),
            beginSave == true
                ? SizedBox(
                    width: 50,
                    child: Center(child: CircularProgressIndicator()))
                : rowAction()
          ],
        ),
      ),
    );
  }

/*
 RegionModelList
  genderModelList
  LanguageAppModelList
 */

  Widget getWidBySwitch(String fieldForEdit) {
    late Widget wid;

    switch (fieldForEdit) {
      case 'NameUser':
        {
          wid = Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: _buildUserNameField,
          );
          break;
        }

      case 'RegionCode':
        {
          wid = Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: _buildUserRegionField,
          );
          break;
        }

      case 'FullAddress':
        {
          wid = Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: _buildFullAddressField,
          );
          break;
        }

      case 'GenderUser':
        {
          wid = Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: _buildGenderField,
          );
          break;
        }

      case 'LangApp':
        {
          wid = Padding(
            padding: const EdgeInsets.all(defaultPadding),
            child: _buildLangAppField,
          );
          break;
        }

      default:
        wid = Padding(
          padding: const EdgeInsets.all(defaultPadding),
          child: Text('No Widget'),
        );
    }

    return wid;

    /*
      ,
            ,
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildRoleField,
            ),
   */
  }

  Widget get _buildUserNameField {
    return Directionality(
      textDirection: TextDirection.rtl, // لعرض الحقول من اليمين إلى اليسار
      child: TextFormField(
        initialValue: UserAppFormData.NameUser,
        decoration: InputDecoration(
          labelText: "الاسم الكامل",
          labelStyle: TextStyle(
            fontSize: 20, // زيادة حجم الخط للعناوين
            color: Colors.black, // جعل الخط باللون الأسود
            fontWeight: FontWeight.bold, // تكثيف الخط للعناوين
          ),
        ),
        onSaved: (String? val) => UserAppFormData.NameUser = val.toString(),
        validator: _validateName,
        style: const TextStyle(
          fontSize: 18, // زيادة حجم الخط للمحتوى
          color: Colors.black, // اللون الأسود للنص
        ),
      ),
    );
  }

  // Widget get _buildUserNameField {
  //   return TextFormField(
  //     initialValue: UserAppFormData.NameUser,
  //     // autovalidateMode: AutovalidateMode.always,
  //     // TODO 4: Change to a TextFormField
  //     decoration: InputDecoration(labelText: "الاسم الكامل"),
  //     // TODO 5: Add onSaved and validator methods
  //     onSaved: (String? val) =>
  //     UserAppFormData.NameUser = val.toString(),
  //     validator: _validateName,
  //     // TODO 9: Add autofocus
  //     // autofocus: true,
  //     // TODO 10: Add a focusNode
  //     // focusNode: _nameFocusNode,
  //   );
  // }
  Widget get _buildUserRegionField {
    return Directionality(
      textDirection: TextDirection.rtl, // لعرض الحقول من اليمين إلى اليسار
      child: FormField<String>(
        initialValue: UserAppFormData.RegionCode ?? 'select',
        onSaved: (String? val) => UserAppFormData.RegionCode = val.toString(),
        builder: (FormFieldState<String> state) {
          return Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, // يجعل النص يتماشى مع المحتوى
            children: <Widget>[
              InputDecorator(
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(0.0),
                  labelText: 'محافظة السكن*',
                  labelStyle: TextStyle(
                    fontSize: 20, // زيادة حجم الخط
                    color: Colors.black, // جعل الخط باللون الأسود
                    fontWeight: FontWeight.bold, // تكثيف الخط للعناوين
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    hint: Text(
                      "حدد المحافظة",
                      style: TextStyle(
                        fontSize: 18, // زيادة حجم الخط داخل Dropdown
                        color: Colors.black, // اللون الأسود للنص
                      ),
                    ),
                    value: UserAppFormData.RegionCode ?? 'select',
                    isDense: true,
                    onChanged: (String? newValue) {
                      setState(() {
                        UserAppFormData.RegionCode = newValue.toString();
                      });
                      state.didChange(newValue.toString());
                    },
                    items: RegionModelList.map((RegionModel map) {
                      return DropdownMenuItem<String>(
                        value: map.name,
                        child: Text(
                          map.name,
                          style: const TextStyle(
                            fontSize: 18, // حجم الخط لعناصر القائمة
                            color: Colors.black, // اللون الأسود لعناصر القائمة
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              if (state.isValid == false)
                Text(
                  state.errorText.toString() == 'null'
                      ? ''
                      : state.errorText.toString(),
                  style: const TextStyle(color: Colors.redAccent),
                )
            ],
          );
        },
        validator: _validateDropDown,
      ),
    );
  }

  // Widget get _buildUserRegionField {
  //   // TODO 8: Wrap the Column with a FormField<bool>
  //   return FormField<String>(
  //     // 1
  //       initialValue: UserAppFormData.RegionCode??'select',
  //       onSaved: (String? val) =>
  //       UserAppFormData.RegionCode = val.toString(),
  //       builder: (FormFieldState<String> state) {
  //         // 2
  //         return Column(
  //           children: <Widget>[
  //             new InputDecorator(
  //               decoration: const InputDecoration(
  //                 contentPadding: EdgeInsets.all(0.0),
  //                 labelText: 'محافظة السكن*',
  //                 // errorText: '_errorText',
  //               ),
  //               // isEmpty: UserAppFormData.CountryOrganization == null,
  //
  //               child: DropdownButtonHideUnderline(
  //                 child:   DropdownButton<String>(
  //                     isExpanded:true,
  //                     hint:   Text("حدد المحافظة"),
  //                     value: UserAppFormData.RegionCode??'select',
  //                     isDense: true,
  //                     onChanged: (String? newValue) {
  //                       setState(() {
  //                         UserAppFormData.RegionCode =
  //                             newValue.toString();
  //                       });
  //                       state.didChange(newValue.toString());
  //                     },
  //                     items: RegionModelList.map((RegionModel map) {
  //                       return   DropdownMenuItem<String>(
  //                         value: map.name,
  //                         child:   Text(map.name,
  //                             style:   TextStyle(color: Colors.black)),
  //                       );
  //                     }).toList()),
  //               ),
  //             ),
  //             if (state.isValid == false)
  //               Text(
  //                 '${state.errorText.toString() == 'null' ? '' : state.errorText.toString()}',
  //                 style: TextStyle(color: Colors.redAccent),
  //               )
  //           ],
  //         );
  //       },
  //       // 7
  //       validator: _validateDropDown //(val) => _validateDropDown(val),
  //   );
  // }
  //FullAddress
  Widget get _buildFullAddressField {
    return TextFormField(
      initialValue: UserAppFormData.FullAddress,
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText: "العنوان الكامل*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) => UserAppFormData.FullAddress = val.toString(),
      validator: _validateName,
      // TODO 9: Add autofocus
      // autofocus: true,
      // TODO 10: Add a focusNode
      // focusNode: _nameFocusNode,
    );
  }

  Widget get _buildEmailField {
    return TextFormField(
      // TODO 4: Change to a TextFormField
      initialValue: UserAppFormData.EmailUser,
      decoration: InputDecoration(labelText: "Email*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) => UserAppFormData.EmailUser = val.toString(),
      validator: _validateEMAIL,
    );
  }

  Widget get _buildMobileField {
    return TextFormField(
      // TODO 4: Change to a TextFormField
      initialValue: UserAppFormData.MobileUser,
      decoration: InputDecoration(labelText: "Mobil*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) => UserAppFormData.MobileUser = val.toString(),
      validator: _validateMobile,
    );
  }

  Widget get _buildBirthDayUserField {
    return TextFormField(
      initialValue: UserAppFormData.BirthDayUser,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText: "BirthDay User*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) => UserAppFormData.BirthDayUser = val.toString(),
      validator: _validateName,
    );
  }

  Widget get _buildGenderField {
    // TODO 8: Wrap the Column with a FormField<bool>
    return FormField<String>(
        // 1
        initialValue: UserAppFormData.GenderUser ?? 'select',
        onSaved: (String? val) => UserAppFormData.GenderUser = val.toString(),
        builder: (FormFieldState<String> state) {
          // 2
          return Column(
            children: <Widget>[
              new InputDecorator(
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(0.0),
                  labelText: 'Gender Gende*',
                  // errorText: '_errorText',
                ),
                // isEmpty: UserAppFormData.CountryOrganization == null,

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text("Select Gender"),
                      value: UserAppFormData.GenderUser ?? 'select',
                      isDense: true,
                      onChanged: (String? newValue) {
                        setState(() {
                          UserAppFormData.GenderUser = newValue.toString();
                        });
                        state.didChange(newValue.toString());
                      },
                      items: genderModelList.map((GenderModel map) {
                        return new DropdownMenuItem<String>(
                          value: map.name,
                          child: new Text(map.name,
                              style: new TextStyle(color: Colors.black)),
                        );
                      }).toList()),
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
        validator: _validateDropDown //(val) => _validateDropDown(val),
        );
  }

  Widget get _buildLangAppField {
    // TODO 8: Wrap the Column with a FormField<bool>
    return FormField<String>(
        // 1
        initialValue: UserAppFormData.LangApp ?? 'select',
        onSaved: (String? val) => UserAppFormData.LangApp = val.toString(),
        builder: (FormFieldState<String> state) {
          // 2
          return Column(
            children: <Widget>[
              new InputDecorator(
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(0.0),
                  labelText: 'لغة التطبيق*',
                  // errorText: '_errorText',
                ),
                // isEmpty: UserAppFormData.CountryOrganization == null,

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text("حدد لغة التطبيق"),
                      value: UserAppFormData.LangApp ?? 'select',
                      isDense: true,
                      onChanged: (String? newValue) {
                        setState(() {
                          UserAppFormData.LangApp = newValue.toString();
                        });
                        state.didChange(newValue.toString());
                      },
                      items: LanguageAppModelList.map((LanguageAppModel map) {
                        return new DropdownMenuItem<String>(
                          value: map.name,
                          child: new Text(map.name,
                              style: new TextStyle(color: Colors.black)),
                        );
                      }).toList()),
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
        validator: _validateDropDown //(val) => _validateDropDown(val),
        );
  }

  Widget get _buildRoleField {
    // TODO 8: Wrap the Column with a FormField<bool>
    return FormField<String>(
        // 1
        initialValue: UserAppFormData.role ?? 'select',
        onSaved: (String? val) => UserAppFormData.role = val.toString(),
        builder: (FormFieldState<String> state) {
          // 2
          return Column(
            children: <Widget>[
              new InputDecorator(
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.all(0.0),
                  labelText: 'Role*',
                  // errorText: '_errorText',
                ),
                // isEmpty: UserAppFormData.CountryOrganization == null,

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text("Select Role"),
                      value: UserAppFormData.role ?? 'select',
                      isDense: true,
                      onChanged: (String? newValue) {
                        setState(() {
                          UserAppFormData.role = newValue.toString();
                        });
                        state.didChange(newValue.toString());
                      },
                      items: roleModelList.map((RoleModel map) {
                        return new DropdownMenuItem<String>(
                          value: map.name,
                          child: new Text(map.name,
                              style: new TextStyle(color: Colors.black)),
                        );
                      }).toList()),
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
        validator: _validateDropDown //(val) => _validateDropDown(val),
        );
  }

  // ListOtherRoleFull lorFull = new ListOtherRoleFull();
  Widget get chklistlorFull {
    return new ListView.builder(
        shrinkWrap: true,
        itemCount: this
            .UserAppFormData
            .otherRoleFull!
            .entries
            .length, // inputslorFull.length,
        itemBuilder: (BuildContext context, int index) {
          return new Card(
            child: new Container(
              padding: new EdgeInsets.all(10.0),
              child: new Column(
                children: <Widget>[
                  new CheckboxListTile(
                      value: this
                          .UserAppFormData
                          .otherRoleFull!
                          .entries
                          .elementAt(index)
                          .value,
                      title: new Text(
                          ' ${this.UserAppFormData.otherRoleFull!.entries.elementAt(index).key}'),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (bool? val) {
                        ItemChangelorFull(val, index);
                      })
                ],
              ),
            ),
          );
        });
  }

  void ItemChangelorFull(bool? val, int index) {
    setState(() {
      this.UserAppFormData.otherRoleFull![this
          .UserAppFormData
          .otherRoleFull!
          .entries
          .elementAt(index)
          .key] = val ?? false;
    });
  }
  // List<bool> inputslorFull = [true,true,false,false];

  // ListOtherRoleCimaline lorCimaline = new ListOtherRoleCimaline();
  Widget get chklistlorCimaline {
    print(UserAppFormData.otherRoleJuhacar!);
    return ListView.builder(
        shrinkWrap: true,
        itemCount: UserAppFormData.otherRoleJuhacar!.length,
        itemBuilder: (BuildContext context, int index) {
          bool chf = UserAppFormData.otherRoleJuhacar!.elementAt(index).status;
          print('chfchf');
          print(chf);
          return Card(
            child: Container(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: <Widget>[
                  CheckboxListTile(
                      value: UserAppFormData.otherRoleJuhacar!
                          .elementAt(index)
                          .status,
                      title: Text(
                          ' ${UserAppFormData.otherRoleJuhacar!.elementAt(index).status}'),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (bool? val) {
                        ItemChangelorCimaline(val, index);
                      })
                ],
              ),
            ),
          );
        });
  }

  void ItemChangelorCimaline(bool? val, int index) {
    setState(() {
      UserAppFormData.otherRoleJuhacar![index].status = val ?? false;
    });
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

  Widget rowAction() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      ActionWid(AddEditMode == 1 ? "حفظ" : "حفظ", 1),
      ActionWid("الغاء", 2)
    ]);
  }

  bool flag = false;

  Widget ActionWid(String title, int doCancel) {
    return Container(
      width: 180,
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
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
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
    print('enter gotoAction');
    if (doCancel == 1) {
      _doRegister();
    } else if (doCancel == 2) {
      Navigator.pop(context);
    }
  }

  Future _doRegister() async {
    if (_key.currentState!.validate() && !isNotHaveImage) {
      // Commit the field values to their variables
      _key.currentState!.save();

      setState(() {
        beginSave = true;
      });
      print('beginEdit');

      MyUsersApp_Provider provider =
          Provider.of<MyUsersApp_Provider>(context, listen: false);

      provider.setViewMainAddEdit(2, UserAppFormData);
      bool retDataEdit = await mDbBasicInfoFun.updateDocFun(
          UserApp.staticNameCollection(),
          UserAppFormData.id.toString(),
          UserAppFormData.toJsonWithOutImage(),
          myUsersApp_Provider.userApp.token.toString(),
          context);

      if (retDataEdit == true) {
        provider.setViewMainAddEdit(0, UserAppFormData);
      }

      setState(() {
        beginSave = false;
      });
      Navigator.pop(context);
      //provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
    }
  }

  final genderModelList = [
    GenderModel('0', "select"),
    GenderModel('1', "ذكر"),
    GenderModel('2', "انثى")
  ];

  final LanguageAppModelList = [
    LanguageAppModel('0', "select"),
    LanguageAppModel('1', "عربي"),
    LanguageAppModel('2', "انكليزي"),
  ];

  final RegionModelList = [
    RegionModel('0', "select"),
    RegionModel('بغداد', 'بغداد'),
    RegionModel('البصرة', 'البصرة'),
    RegionModel('نينوى', 'نينوى'),
    RegionModel('أربيل', 'أربيل'),
    RegionModel('النجف', 'النجف'),
    RegionModel('ذي قار', 'ذي قار'),
    RegionModel('كركوك', 'كركوك'),
    RegionModel('الأنبار', 'الأنبار'),
    RegionModel('ديالى', 'ديالى'),
    RegionModel('المثنى', 'المثنى'),
    RegionModel('القادسية', 'القادسية'),
    RegionModel('ميسان', 'ميسان'),
    RegionModel('واسط', 'واسط'),
    RegionModel('صلاح الدين', 'صلاح الدين'),
    RegionModel('دهوك', 'دهوك'),
    RegionModel('السليمانية', 'السليمانية'),
    RegionModel('بابل', 'بابل'),
    RegionModel('كربلاء', 'كربلاء'),
  ];

  final roleModelList = [
    RoleModel('0', "select"),
    //developer
    // RoleModel('1', "developer"),
    // RoleModel('2', "FullAdmin"),
    RoleModel('٣', "user"),
  ];
//LanguageAppModel
//RegionModel
//GenderModel
}

String getStringID(String? cimalineID) {
  if (cimalineID == null || cimalineID.isEmpty) return 'select';
  return cimalineID;
}

//LanguageAppModel
//RegionModel
//GenderModel

class GenderModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  GenderModel(this.id, this.name);
}

//LanguageAppModel
//RegionModel
class RegionModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  RegionModel(this.id, this.name);
}

class LanguageAppModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  LanguageAppModel(this.id, this.name);
}

class RoleModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  RoleModel(this.id, this.name);
}

String ChkSelectItemID(List<String> lldO, String? IDITem) {
  if (IDITem == null || IDITem.isEmpty) return 'select';

  // String rtid ='select';
  bool itshere = false;
  lldO.forEach((elementId) {
    if (elementId == IDITem) {
      itshere = true;
    }
  });

  if (itshere == true) return IDITem;

  return 'select';
}
