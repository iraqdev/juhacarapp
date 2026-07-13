import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/MyToFromServer/admin_service.dart';
import 'package:juhacar/MyToFromServer/uploadservices/uint8listToBase64.dart';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/OrganizationModel.dart';
import 'package:juhacar/model/userapp.dart';
import 'package:juhacar/provider/ManageUsersApp_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nanoid/nanoid.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as pathF;
import 'package:image/image.dart' as myimage;
class MainAddEditPage extends StatefulWidget {
  const MainAddEditPage({Key? key}) : super(key: key);

  @override
  _MainAddEditPageState createState() => _MainAddEditPageState();
}

class _MainAddEditPageState extends State<MainAddEditPage> {
  late UserApp UserAppFormData; // = new OrganizationModel('','','','','','',null);

  int AddEditMode = 0;
  bool getImage = false;
  var task;
  bool beginSave=false;
  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  final picker = ImagePicker();
  File? _selectedImage;
  Admin_Services admin_Services = Admin_Services();
  String token="";
  bool loadf=false;
  late MyUsersApp_Provider myUsersApp_Provider;
  late SocketService socketService;
  @override
  void initState() {
    super.initState();
      myUsersApp_Provider =
    Provider.of<MyUsersApp_Provider>(context, listen: false);
    loadf=false;
    token = myUsersApp_Provider.userApp.token.toString();
    final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);

    this.UserAppFormData = provider.userApp;
    AddEditMode = provider.viewMainAddEdit;



    if (AddEditMode == 1) {

      // UserAppFormData.idMinistryModel = 'select';
      // UserAppFormData.idInstitutionsModel = 'select';
      // UserAppFormData.idBranchModel = 'select';
    }
    UserAppFormData.role==null||  UserAppFormData.role!.isEmpty ? UserAppFormData.role = 'select':UserAppFormData.role = UserAppFormData.role;
    UserAppFormData.GenderUser==null||  UserAppFormData.GenderUser!.isEmpty ? UserAppFormData.GenderUser = 'select':UserAppFormData.GenderUser = UserAppFormData.GenderUser;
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
            if (getImage == true)
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: Text(
                  'رجاءً قم برفع الصورة',
                  style: TextStyle(color: Colors.redAccent, fontSize: 12),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: imageProfileChange(),
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildUserNameField,
            ),
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildEmailField,
            // ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildMobileField,
            ),
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildBirthDayUserField,
            // ),
            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildGenderField,
            // ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildRoleField,
            ),
            // if(lp!=null && lp!.length>0)
            //  Padding(
            //    padding: const EdgeInsets.all(defaultPadding),
            //    child: _buildCimalineIDField,
            //  ),


            // if(UserAppFormData.role =='fulladmin')
            //  Padding(
            //    padding: const EdgeInsets.all(defaultPadding),
            //    child: chklistlorFull,
            //  ),
            if(UserAppFormData.role =='developer')
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: chkListBackOffice,
              ),

            //_buildidBranchModelField
            SizedBox(height: defaultPadding),
            beginSave==true
                ?Image.asset('assets/loader.gif')
                :rowAction()
          ],
        ),
      ),
    );
  }

  Widget imageProfileChange( ) {
    return GestureDetector(
      onTap: () async {
        editInfo==true?
        showSnackBar(context, 'توجد عملية تحديث غير منتهية')
            :
        MypickImage(context);
        // if (events.isEmpty) return;
        // accessFile(events.first);
      },
      child:
      Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(top: 40),
        width: double.infinity,
        child: Stack(
          children: [
            editInfo==true?
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 40,
              child:

              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 39,


                backgroundImage: Image.asset("assets/loader.gif").image,
              )
              ,
            )

                :
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 40,
              child:


              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 39,


                backgroundImage:

                AddEditMode==1?
                _photo != null?
                Image.file( _photo!).image
                    :
                Image.asset("assets/icons/gallery.png").image
                    :

                UserAppFormData.urlImageAvatar != null &&
                    UserAppFormData.urlImageAvatar!['filename'] != null &&
                    UserAppFormData.urlImageAvatar!['filename'].toString().trim().isNotEmpty?
                Image.network(
                  //userApp.urlImageAvatar!['filename'].toString()
                  // '${firebaseUploadPublicUrl("thumbnail"+UserAppFormData.urlImageAvatar!['filename'].toString())}',
                  '${firebaseUploadPublicUrl(UserAppFormData.urlImageAvatar!['filename'].toString())}',
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  fit: BoxFit.fitHeight,
                  errorBuilder: (context, exception, stackTrack) => Icon(
                    Icons.error,
                    size: 32,
                  ),
                  height: 114,
                  width: 114,
                  // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                  headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                    'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
                  },



                ).image
                    :
                Image.asset("assets/icons/gallery.png").image,
              )

              ,
            )

            ,
            // buildZone1(context),
            Positioned(
                bottom: 0,
                left: 50,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 10.6,
                    backgroundColor: const Color(0xFF3B82F6),
                    child:  const Icon(Icons.camera_alt,color: Colors.amber,size: 20,),
                  ),
                ))
          ],
        ),
      ),
    );
  }
  File? _photo;
  Future MypickImage(BuildContext context) async {

    final ImagePicker _picker = ImagePicker();
    final pickedFile=
    await picker.pickImage(source: ImageSource.gallery);
    // final pickedFile = await picker.getImage(source: ImageSource.camera);

    setState(() {
      if (pickedFile != null) {
        _photo = File(pickedFile.path);
        if(AddEditMode==1){
          // UserApp UserAppFormData = provider.userApp;
          setState(() {
            getImage=  true;
          });
        }else{
          uploadFile(context);
        }

      } else {
        print('No image selected.');
      }
    });
    //.buffer.asUint8List()
    //   uploadImageToFirebase(context);
    //
  }

  bool editInfo = false;
  Future uploadFile(BuildContext context) async {
    if (_photo == null) return;


    setState(() {
      editInfo=true;
    });

    String Filename = pathF.basename(_photo!.path);

    var FileMIME = lookupMimeType(Filename); //_photo.absolute;// await controller1.getFileMIME(event);
    var FileSize = await _photo!.length();
    var FileData = await _photo!.readAsBytes();
    var FileUrl = _photo!.path;
    var custom_length_id = nanoid(10);

    print(FileMIME);
    print(FileSize);

    // print(FileData);
    print(FileUrl);
    print(custom_length_id);
    var fileType = FileMIME!.split('/')[0];
    myimage.Image? image = await myimage.decodeImage(FileData);
    myimage.Image thumbnail = myimage.copyResize( image!, width: 128, height: 128);

//// Encode the thumbnail as a JPEG file
    List<int> thumbnailData = myimage.encodeJpg(thumbnail);
    Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

    MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
    String headerB64 = uint8ListTob64(FileData);

    String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);

    Filename = (custom_length_id + Filename);

    if (FileMIME == 'image/jpeg' || FileMIME == 'image/png') {
      // if(mounted){}
      bool retAvatar =   await mDbBasicInfoFun.setReplaceOnceImageFun(
          UserApp.staticNameCollection(),
          UserAppFormData.id.toString(),
          // {"urlImageAvatar": Filename},
          {'urlImageAvatar':{ "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
          }
          },
          myUsersApp_Provider.userApp.token.toString(),
          'urlImageAvatar',
          { "blop": headerB64,
            "blopthumbnail": thumbnailDataU8HeaderB64,
            "filename": Filename,
            "mime": FileMIME,
            "filesize": FileSize,
            'ViewerType':'Image'
          },

          context
      );

      print(retAvatar);
      if(retAvatar==true){
        UserAppFormData.urlImageAvatar=new MetaDataModel.fromMap({ "filename": Filename,
          "mime": FileMIME,
          "filesize": FileSize,
        }).toJson();

      }
      setState(() {
        editInfo=false;
      });
    }

  }




  Widget get _buildUserNameField {
    return TextFormField(
      initialValue: UserAppFormData.NameUser,
      // autovalidateMode: AutovalidateMode.always,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText: "Name User*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      UserAppFormData.NameUser = val.toString(),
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
      onSaved: (String? val) =>
      UserAppFormData.EmailUser = val.toString(),
      validator: _validateEMAIL,
    );
  }


  Widget get _buildMobileField {
    return TextFormField(
      // TODO 4: Change to a TextFormField
      initialValue: UserAppFormData.MobileUser,
      decoration: InputDecoration(labelText: "Mobil*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      UserAppFormData.MobileUser = val.toString(),
      validator: _validateMobile,
    );
  }


  Widget get _buildBirthDayUserField {
    return TextFormField(
      initialValue: UserAppFormData.BirthDayUser,
      // TODO 4: Change to a TextFormField
      decoration: InputDecoration(labelText: "BirthDay User*"),
      // TODO 5: Add onSaved and validator methods
      onSaved: (String? val) =>
      UserAppFormData.BirthDayUser = val.toString(),
      validator: _validateName,
    );
  }


  // Widget get _buildGenderField {
  //   // TODO 8: Wrap the Column with a FormField<bool>
  //   return FormField<String>(
  //     // 1
  //       initialValue: UserAppFormData.GenderUser??'select',
  //       onSaved: (String? val) =>
  //       UserAppFormData.GenderUser = val.toString(),
  //       builder: (FormFieldState<String> state) {
  //         // 2
  //         return Column(
  //           children: <Widget>[
  //             new InputDecorator(
  //               decoration: const InputDecoration(
  //                 contentPadding: EdgeInsets.all(0.0),
  //                 labelText: 'Gender Gende*',
  //                 // errorText: '_errorText',
  //               ),
  //               // isEmpty: UserAppFormData.CountryOrganization == null,
  //
  //               child: DropdownButtonHideUnderline(
  //                 child:   DropdownButton<String>(
  //                     isExpanded:true,
  //                     hint:   Text("Select Gender"),
  //                     value: UserAppFormData.GenderUser??'select',
  //                     isDense: true,
  //                     onChanged: (String? newValue) {
  //                       setState(() {
  //                         UserAppFormData.GenderUser =
  //                             newValue.toString();
  //                       });
  //                       state.didChange(newValue.toString());
  //                     },
  //                     items: genderModelList.map((GenderModel map) {
  //                       return new DropdownMenuItem<String>(
  //                         value: map.name,
  //                         child: new Text(map.name,
  //                             style: new TextStyle(color: Colors.black)),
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
  Widget get _buildGenderField {
    return FormField<String>(
      initialValue: UserAppFormData.GenderUser ?? 'select',
      onSaved: (String? val) => UserAppFormData.GenderUser = val,
      builder: (FormFieldState<String> state) {
        return Column(
          children: <Widget>[
            InputDecorator(
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.all(0.0),
                labelText: 'Gender*',
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: Text("Select Gender"),
                  value: genderModelList
                      .map((e) => e.name)
                      .contains(UserAppFormData.GenderUser)
                      ? UserAppFormData.GenderUser
                      : 'select', // Ensure valid selection
                  isDense: true,
                  onChanged: (String? newValue) {
                    setState(() {
                      UserAppFormData.GenderUser = newValue;
                    });
                    state.didChange(newValue);
                  },
                  items: genderModelList.map((GenderModel map) {
                    return DropdownMenuItem<String>(
                      value: map.name,
                      child: Text(map.name, style: TextStyle(color: Colors.black)),
                    );
                  }).toList(),
                ),
              ),
            ),
            if (state.hasError)
              Text(
                state.errorText!,
                style: TextStyle(color: Colors.redAccent),
              ),
          ],
        );
      },
      validator: _validateDropDown,
    );
  }

  Widget get _buildRoleField {
    return FormField<String>(
      initialValue: UserAppFormData.role ?? 'select',
      onSaved: (String? val) => UserAppFormData.role = val,
      builder: (FormFieldState<String> state) {
        return Column(
          children: <Widget>[
            InputDecorator(
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.all(0.0),
                labelText: 'Role*',
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: Text("Select Role"),
                  value: roleModelList
                      .map((e) => e.name)
                      .contains(UserAppFormData.role)
                      ? UserAppFormData.role
                      : 'select', // Ensure valid selection
                  isDense: true,
                  onChanged: (String? newValue) {
                    setState(() {
                      print(newValue);
                      UserAppFormData.role = newValue;
                    });
                    state.didChange(newValue);
                  },
                  items: roleModelList.map((RoleModel map) {
                    return DropdownMenuItem<String>(
                      value: map.name,
                      child: Text(map.name, style: TextStyle(color: Colors.black)),
                    );
                  }).toList(),
                ),
              ),
            ),
            if (state.hasError)
              Text(
                state.errorText!,
                style: TextStyle(color: Colors.redAccent),
              ),
          ],
        );
      },
      validator: _validateDropDown,
    );
  }

  // Widget get _buildRoleField {
  //   // TODO 8: Wrap the Column with a FormField<bool>
  //   return FormField<String>(
  //     // 1
  //       initialValue: UserAppFormData.role??'select',
  //       onSaved: (String? val) =>
  //       UserAppFormData.role = val.toString(),
  //       builder: (FormFieldState<String> state) {
  //         // 2
  //         return Column(
  //           children: <Widget>[
  //             new InputDecorator(
  //               decoration: const InputDecoration(
  //                 contentPadding: EdgeInsets.all(0.0),
  //                 labelText: 'Role*',
  //                 // errorText: '_errorText',
  //               ),
  //               // isEmpty: UserAppFormData.CountryOrganization == null,
  //
  //               child: DropdownButtonHideUnderline(
  //                 child:   DropdownButton<String>(
  //                     isExpanded:true,
  //                     hint:   Text("Select Role"),
  //                     value: UserAppFormData.role??'select',
  //                     isDense: true,
  //                     onChanged: (String? newValue) {
  //                       setState(() {
  //                         UserAppFormData.role =
  //                             newValue.toString();
  //                       });
  //                       state.didChange(newValue.toString());
  //                     },
  //                     items: roleModelList.map((RoleModel map) {
  //                       return new DropdownMenuItem<String>(
  //                         value: map.name,
  //                         child: new Text(map.name,
  //                             style: new TextStyle(color: Colors.black)),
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
  //




  // ListOtherRoleCimaline lorCimaline = new ListOtherRoleCimaline();
  Widget get chkListBackOffice{
    print(UserAppFormData.otherRoleJuhacar!);
    return   ListView.builder(
        shrinkWrap:true,
        itemCount:  UserAppFormData.otherRoleJuhacar!.length,
        itemBuilder: (BuildContext context, int index){

          bool chf= UserAppFormData.otherRoleJuhacar![index].status  ;


          return   Card(
            child:   Container(
              padding:  const EdgeInsets.all(10.0),
              child:   Column(
                children: <Widget>[
                    CheckboxListTile(
                      value: UserAppFormData.otherRoleJuhacar![index].status ,
                      title:   Text(' ${UserAppFormData.otherRoleJuhacar![index].role}'),
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged:(bool? val){ItemChangelorackOffice(val, index);}
                  )
                ],
              ),
            ),
          );

        }
    );
  }
  void ItemChangelorackOffice(bool? val,int index){
    setState(() {
      UserAppFormData.otherRoleJuhacar![index].status = val??false;
      //[ UserAppFormData.otherRoleJuhacar!.elementAt(index).role]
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
    RegExp regex = RegExp(
        r'(^(?:[+0]9)?[0-9]{10,12}$)');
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

  String? _validateDropDownObject(OrganizationModel? prod) {

    if(prod==null) return 'املئ الحقل null';

    if (prod.NameOrganization == 'select')
      return 'املئ الحقل select';
    // else if (Name.isEmpty)
    //   return 'املئ الحقل';
    else
      // 4
      return null;
  }



  Widget rowAction() {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [ActionWid(AddEditMode==1?"Add":"Edit", 1), ActionWid("الغاء", 2)]);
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
        child: Text(title,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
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
    } else if (doCancel == 2){
      final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(
          context,
          listen: false);
      // if (AddEditMode == 1) {
      // OrganizationModel organizationModel = provider.organizationModel;
      // organizationModel.datatoUpload = FileData;
      provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
      // }

    }
  }


  Future _doRegister() async {
       
    print('enter regster');
    // TODO 3: Add validation and saving here
    final provider = Provider.of<ManageUsersAppAddEditBuffer_Provider>(context, listen: false);

    bool itsOk = getImage;
    if(AddEditMode==2){
      itsOk=true;
    }
    if (_key.currentState!.validate() && itsOk) {
      // Commit the field values to their variables
      _key.currentState!.save();
      try{
       

          print('enter do currentState');
          _key.currentState!.save();

          if (AddEditMode == 1) {
            if (_photo == null) return;
            setState(() {
              beginSave=true;
            });



            String Filename = pathF.basename(_photo!.path);

            var FileMIME = lookupMimeType(
                Filename); //_photo.absolute;// await controller1.getFileMIME(event);
            var FileSize = await _photo!.length();
            var FileData = await _photo!.readAsBytes();
            var FileUrl = _photo!.path;
            var custom_length_id = nanoid(10);

            print(FileMIME);
            print(FileSize);
            print(FileUrl);
            print(custom_length_id);
            var fileType = FileMIME!.split('/')[0];
            myimage.Image? image = await myimage.decodeImage(FileData);
            myimage.Image thumbnail = myimage.copyResize( image!, width: 128, height: 128);

             //// Encode the thumbnail as a JPEG file
            List<int> thumbnailData = myimage.encodeJpg(thumbnail);
            Uint8List? thumbnailDataU8 = Uint8List.fromList(thumbnailData);

            MDbBasicInfoFun mDbBasicInfoFun = new MDbBasicInfoFun();
            String headerB64 = uint8ListTob64(FileData);
            String thumbnailDataU8HeaderB64 = uint8ListTob64(thumbnailDataU8);
            Filename = (custom_length_id + Filename);

            if (!(FileMIME == 'image/jpeg' || FileMIME == 'image/png')) return;

            final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
            UserAppFormData.setDynVal(
                'urlImageAvatar',
                { "filename": Filename,
                  "mime": FileMIME,
                  "filesize": FileSize,
                });
            final listImage = [{ "blop": headerB64,
              "blopthumbnail": thumbnailDataU8HeaderB64,
              "filename": Filename,
              "mime": FileMIME,
              "filesize": FileSize,
              'ViewerType':'Image'
            }];


            UserAppFormData.EmailUser=UserAppFormData.MobileUser;
            UserAppFormData.password=UserAppFormData.MobileUser.toString();
            String id = await admin_Services.AddNewUser(UserApp.staticNameCollection(),UserAppFormData.toJsonAddNew(),myUsersApp_Provider.userApp.token.toString(),listImage,context);


            setState(() {
              beginSave=false;
            });


            try{
              await new Future.delayed(new Duration(milliseconds: 500), () {
                provider.setViewMainAddEdit(0, new UserApp.fromMapID('', UserApp.staticToJsonID()));
              });
            }catch(expcreate){
              print('create user' + expcreate.toString());
            }

          }else{
            setState(() {
              beginSave=true;
            });
            print('beginEdit');

            final myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);



            await admin_Services.UpdateUserWithOutAvatar(UserApp.staticNameCollection(),UserAppFormData.id.toString(),UserAppFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString() ,context);

            setState(() {
              beginSave=false;
            });
            //toJsonWithOutImage
            provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));

          }
       

      }catch(exp){
        print('dost user' +exp.toString());
      }
      // if (AddEditMode == 1) {
      //
      //   setState(() {
      //     beginSave=true;
      //   });
      //   print('beginEdit');
      //
      //
      //   setState(() {
      //     beginSave=false;
      //   });
      //   provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
      //
      // }else{
      //   setState(() {
      //     beginSave=true;
      //   });
      //   print('beginEdit');
      //
      //   String id = await admin_Services.UpdateUserWithOutAvatar(UserApp.staticNameCollection(),UserAppFormData.id.toString(),UserAppFormData.toJsonWithOutImage(),myUsersApp_Provider.userApp.token.toString(),context);
      //
      //
      //   setState(() {
      //     beginSave=false;
      //   });
      //   //toJsonWithOutImage
      //   provider.setViewMainAddEdit(0,new UserApp.fromMapID('', UserApp.staticToJsonID()));
      //
      // }
    
    } else{
        print('youhave mise in input');
        }

  }



  final genderModelList = [
    GenderModel('0', "select"),
    GenderModel('1', "Male"),
    GenderModel('2', "Female")
  ];

  final roleModelList = [
    RoleModel('1', "user"),
    RoleModel('2', "store"),
    RoleModel('4', "developer"),




  ];
}

String getStringID(String? cimalineID) {

  if(cimalineID==null || cimalineID.isEmpty) return 'select';
  return cimalineID;
}



class GenderModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  GenderModel(this.id, this.name);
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
String ChkSelectItemID(List<String> lldO,String? IDITem) {

  if(IDITem==null || IDITem.isEmpty) return 'select';


  // String rtid ='select';
  bool itshere=false;
  lldO.forEach((elementId) {
    if(elementId==IDITem)
    {
      itshere=true;
    }
  });

  if(itshere==true) return IDITem;


  return 'select';

}