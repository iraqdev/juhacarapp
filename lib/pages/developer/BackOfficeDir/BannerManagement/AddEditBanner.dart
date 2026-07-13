import 'dart:io';
import 'dart:ui';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/FunServices/ImageVideoSelectServices.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'package:juhacar/model/juhacarModels/BannerItemModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:uuid/uuid.dart';

class MainAddEditBannerItemModelPage extends StatefulWidget {
  const MainAddEditBannerItemModelPage({Key? key}) : super(key: key);

  @override
  _MainAddEditBannerItemModelPageState createState() =>
      _MainAddEditBannerItemModelPageState();
}

class _MainAddEditBannerItemModelPageState
    extends State<MainAddEditBannerItemModelPage> {
  late BannerItemModel bannerItemModelFormData;

  int AddEditMode = 0;

  final FocusNode _nameFocusNode = FocusNode();
  // TODO 2: Add a GlobalKey
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  @override
  void initState() {
    super.initState();

    myUsersApp_Provider =
        Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider =
        Provider.of<GeneralProvider_provider>(context, listen: false);

    this.bannerItemModelFormData = generalProvider.bannerItemModel;

    AddEditMode = generalProvider.viewBannerItemModelAddEdit;

    if (AddEditMode == 1) {
      bannerItemModelFormData.StatusShow = 0;
    }
    lddStatusShow = [CompoModel(0, "select")];
    lddStatusShow.add(CompoModel(1, 'online'));
    lddStatusShow.add(CompoModel(2, 'offline'));
    lddStatusShow.add(CompoModel(3, 'expired'));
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
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildTitleBannerField,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildStatusShowField,
            ),

            Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: _buildDurationsLimitedField,
            ),
            Container(
              margin: const EdgeInsets.all(4),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: bannerItemModelFormData.AddEditMode == 1
                    ? bannerItemModelFormData.photoF != null
                        ? Image.file(bannerItemModelFormData.photoF!)
                        : Image.asset(
                            'assets/juhacarimg/iconluncher.jpg',
                            height: 125,
                            width: 500,
                          )
                    : Image.network(
                        '${firebaseUploadPublicUrl(bannerItemModelFormData.FullMedia!.filename.toString())}',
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
                        fit: BoxFit.cover,
                        errorBuilder: (context, exception, stackTrack) => Icon(
                          Icons.error,
                          size: 32,
                        ),
                        // height: 114,
                        // height:(MediaQuery.of(context).size.height *0.55)/2.2,
                        // width: double.infinity,
                        // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                        headers: {
                          'Content-Type': 'application/json; charset=UTF-8',
                          'x-auth-token':
                              myUsersApp_Provider.userApp.token.toString(),
                        },
                      ),
              ),
            ),
            InkWell(
                onTap: () {
                  // if(coreMainModelFromData.ListMedia!.where((element) => element.ViewerType=='Image').toList().length<5)
                  MypickImage(context, 'Image', 'Image');
                },
                child: AddImageButtons(
                  lengthType: 1,
                )),

            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildFullMediaField,
            // ),

            // Padding(
            //   padding: const EdgeInsets.all(defaultPadding),
            //   child: _buildTypeAheadField,
            // ),

            SizedBox(height: defaultPadding),
            beginSave == true ? Image.asset('assets/loader.gif') : rowAction()
          ],
        ),
      ),
    );
  }

  /*

     String  idint  Indexdouble  widthMediadynamic  BannerMediaString  BackgroundColordouble  bottomMediadouble  topMediadouble  rightMediadouble  hieghtMediadouble  leftMediaString  TitleBannerString  DescBannerString  TitleColorString  BtnColorString  BtnTitleString  BtnNavigationint  StatusShowDateTime  DataRealseString  VersionDateTime  DateExpireString  StoreIdString  StoreTitledynamic  StoreImgString  CoreIdString  ForWhereint  DurationsLimiteddynamic  FullMediadynamic  StickyMedia
   */

  Widget get _buildTitleBannerField {
    return Container(
        width: 330,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  'Title Banner *',
                  // bannerItemModelFormData.getTransEnAr('TitleBanner','en') + "*",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                        bannerItemModelFormData.TitleBanner.toString(),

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
                        bannerItemModelFormData.TitleBanner = val.toString(),
                    validator: _validateTitleBanner,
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
  String? _validateTitleBanner(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }

  List<CompoModel> lddStatusShow = [];
  Widget get _buildStatusShowField {
    return Container(
      width: 330,
      height: 120,
      decoration: BoxDecoration(color: Colors.white),
      padding:
          EdgeInsets.symmetric(horizontal: 2, vertical: defaultPadding / 2),
      child: FormField<String>(
        initialValue: lddStatusShow
            .firstWhere(
              (element) => element.id == bannerItemModelFormData.StatusShow,
              orElse: () => lddStatusShow[0],
            )
            .id
            .toString(), // Ensure the initial value matches one of the DropdownMenuItem values
        onSaved: (String? val) =>
            bannerItemModelFormData.StatusShow = int.parse(val!),
        builder: (FormFieldState<String> state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  " Status Show * ",
                  style: TextStyle(color: Colors.black, fontSize: 16),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0, left: 4),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey, width: 0.5),
                    borderRadius: BorderRadius.all(Radius.circular(9)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      dropdownColor: Colors.white,
                      focusColor: Colors.white,
                      value: bannerItemModelFormData.StatusShow?.toString(),
                      isDense: true,
                      onChanged: (String? newValue) {
                        setState(() {
                          bannerItemModelFormData.StatusShow =
                              int.parse(newValue!);
                        });
                        state.didChange(newValue);
                      },
                      items: lddStatusShow.map((CompoModel map) {
                        return DropdownMenuItem<String>(
                          value: map.id.toString(),
                          child: Text(
                            map.name,
                            style: TextStyle(
                              color: map.name == 'select'
                                  ? Colors.grey
                                  : Colors.black,
                              fontSize: map.name == 'select' ? 16 : 18,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              if (!state.isValid)
                Text(
                  state.errorText ?? '',
                  style: TextStyle(color: Colors.redAccent),
                ),
            ],
          );
        },
        validator: _validateStatusShowDropDown,
      ),
    );
  }

  String? _validateStatusShowDropDown(String? Name) {
    if (Name!.trim() == 'select')
      return 'املئ الحقل';
    else if (Name.isEmpty)
      return 'املئ الحقل';
    else
      // 4
      return null;
  }

  Widget get _buildDurationsLimitedField {
    return Container(
        width: 330,
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 4.0, left: 8),
                child: Text(
                  " Durations Limited *",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            Padding(
                padding: const EdgeInsets.all(4.0),
                child: SizedBox(
                  height: 80,
                  child: TextFormField(
                    initialValue:
                        bannerItemModelFormData.DurationsLimited.toString(),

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
                    onSaved: (String? val) => bannerItemModelFormData
                        .DurationsLimited = int.parse(val.toString()),
                    validator: _validateDurationsLimited,
                    keyboardType: TextInputType.numberWithOptions(
                        decimal: false, signed: false),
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
  String? _validateDurationsLimited(String? input) {
    final isDigitsOnly = int.tryParse(input.toString());
    return isDigitsOnly == null ? 'Input needs to be digits only' : null;
  }

  OverlayEntry? _overlayEntry;

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                _overlayEntry?.remove();
              },
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
    }
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  final picker = ImagePicker();
  int loaderTest = 0;
  Future MypickImage(
      BuildContext context, String MediaType, String ViewerType) async {
    setState(() {
      loaderTest = 1;
    });
    print('loaderTest 1');
    print(DateTime.now());
    print(loaderTest);
    late var pickedFile;

    try {
      if (MediaType == 'Video') {
        pickedFile =
            await picker.pickVideo(source: ImageSource.gallery); //panorama
      } else {
        if (ViewerType == 'Panorama') {
          pickedFile =
              await picker.pickImage(source: ImageSource.gallery); //panorama
        } else {
          pickedFile = await picker.pickMultiImage(
              imageQuality: 100, // To set quality of images
              maxHeight:
                  1280, // To set maxheight of images that you want in your app
              maxWidth: 1280); //panorama
        }
      }

      if (pickedFile != null) {
        setState(() {
          loaderTest = 2;
        });
        _showOverlay();
        if (MediaType == 'Image' && ViewerType == 'Image') {
          List<XFile> xfilePick = pickedFile;

          // if atleast 1 images is selected it will add
          // all images in selectedImages
          // variable so that we can easily show them in UI
          if (xfilePick.isNotEmpty) {
            if (xfilePick.length > 1) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('اكثر من المسموح')));
              return;
            }
            bool itsAllImage = true;
            for (var i = 0; i < xfilePick.length; i++) {
              final MetaDataModel metaDataModel =
                  await getImageMetadata(context, xfilePick[i].path);
              // if(metaDataModel.checkAspectRatio==1){
              await selectedMedia(context, MediaType, ViewerType,
                  xfilePick[i].path, metaDataModel);
              // }else{
              //   itsAllImage=false;
              // }
            }
            if (itsAllImage == false) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('بعض الصور غير صحيحة')));
            }
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لم تقم باختيار اي شيء')));
          }
        } else if (ViewerType == 'Panorama') {
          ///add check
          final MetaDataModel metaDataModel =
              await getImageMetadata(context, pickedFile.path);
          if (metaDataModel.checkAspectRatio == 2) {
            await selectedMedia(
                context, MediaType, ViewerType, pickedFile.path, metaDataModel);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('الصورة ليست بانوراما')));
          }
        } else {
          final MetaDataModel metaDataModel =
              await getVideoMetadata(pickedFile.path);

          if (metaDataModel.checkAspectRatio == 0) return;

          if (ViewerType == 'Video' && metaDataModel.checkAspectRatio != 1) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لم تقم باختيار فديو')));
            return;
          }
          if (ViewerType == 'Reels' && metaDataModel.checkAspectRatio != 2) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لم تقم باختيار رييلز')));
            return;
          }
          await selectedMedia(
              context, MediaType, ViewerType, pickedFile.path, metaDataModel);
        }
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Nothing is selected')));
      }
    } catch (exp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(exp.toString())));
    } finally {
      setState(() {
        loaderTest = 0;
      });
      _removeOverlay();
    }
  }

  int ind = 0;

  Future<void> selectedMedia(BuildContext context, String MediaType,
      String ViewerType, String pathFS, MetaDataModel metaDataModel) async {
    try {
      File? _photo = File(pathFS);

      var uuid = Uuid();

      ind++;
      metaDataModel.id = uuid.v4();

      metaDataModel.Index = ind;

      if (AddEditMode == 1) {
        bannerItemModelFormData.photoF = _photo;
        bannerItemModelFormData.AddEditMode = 1;
        bannerItemModelFormData.FullMedia = metaDataModel;
      } else {
        bannerItemModelFormData.photoF = null;
        bannerItemModelFormData.AddEditMode = 2;

        try {
          setState(() {
            loaderTest = 2;
          });

          Map<String, dynamic> fileSource = {
            "blop": metaDataModel.mainBase64,
            "blopthumbnail": metaDataModel.thumbnailBase64,
            "filename": metaDataModel.filename,
            "mime": metaDataModel.mime,
            "filesize": metaDataModel.filesize,
            "ViewerType": 'Image',
            'coreornot': true
          };

          bool IsAdded = await basicInfo.setReplaceOnceImageFun(
              BannerItemModel.staticNameCollection(),
              bannerItemModelFormData.id.toString(),
              bannerItemModelFormData.toJsonID(),
              myUsersApp_Provider.userApp.token.toString(),
              BannerItemModel.FullMediaFN(),
              fileSource,
              context);
          if (IsAdded) {
            bannerItemModelFormData.AddEditMode = 2;
            bannerItemModelFormData.FullMedia = metaDataModel;
            generalProvider.setViewBannerItemModelAddEdit(AddEditMode,
                BannerItemModel.fromMap(bannerItemModelFormData.toJsonID()));
            print('Is add to List');
          }
        } catch (exp) {
          print(exp.toString());
        } finally {
          setState(() {
            loaderTest = 0;
          });
        }
      }
    } catch (exp) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(exp.toString())));
    } finally {
      loaderTest = 0;
      setState(() {});
    }
  }

  Widget rowAction() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
      ActionWid(AddEditMode == 1 ? "Add" : "Edit", 1),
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
    print('enter gotoAction');
    if (doCancel == 1) {
      _doRegister();
    } else if (doCancel == 2) {
      generalProvider.setViewBannerItemModelAddEdit(0,
          new BannerItemModel.fromMapID('', BannerItemModel.staticToJsonID()));
    }
  }

  bool beginSave = false;
  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  Future _doRegister() async {
    if (_key.currentState!.validate() == false) return;
    if (beginSave) return; // Prevent multiple clicks
    print('beginSave $beginSave');
    //CREATE INDEX idx_list_attributes ON public."CoreMainModel" USING GIN ("ListAttributes");
    setState(() {
      beginSave = true;
    });
    try {
      if (AddEditMode == 1) {
        print('t 1');
        // if (coreMainModelFromData.ListMedia!.length==0) return;
        // if (coreMainModelFromData.ListAttributes!.length==0) return;
        setState(() {
          beginSave = true;
        });

        List<Map<String, dynamic>> listImage = [];
        if (bannerItemModelFormData.FullMedia != null) {
          MetaDataModel elementListMedia = bannerItemModelFormData.FullMedia ??
              new MetaDataModel.fromMap(MetaDataModel.staticToJsonID());
          listImage.add({
            "blop": elementListMedia.mainBase64,
            "blopthumbnail": elementListMedia.thumbnailBase64,
            "filename": elementListMedia.filename,
            "mime": elementListMedia.mime,
            "filesize": elementListMedia.filesize,
            "ViewerType": 'Image',
            'coreornot': false
          });
        }
        print(listImage[0]);

        Map<String, dynamic> objRet = await basicInfo.addAnyDocWithRetObjFun(
            BannerItemModel.staticNameCollection(),
            bannerItemModelFormData.toJson(),
            myUsersApp_Provider.userApp.token.toString(),
            listImage,
            context,
            2);
        if (objRet['id'] != null && objRet['id'].toString().isNotEmpty) {
          BannerItemModel bannerItemModelreturn =
              BannerItemModel.fromMap(objRet);

          bannerItemModelreturn.AddEditMode = 2;

          //gCoreMainProvider.addItem(context,  coreMainModelreturn);
        }
      } else {
        setState(() {
          beginSave = true;
        });

        await basicInfo.updateDocFun(
            BannerItemModel.staticNameCollection(),
            bannerItemModelFormData.id.toString(),
            bannerItemModelFormData.toJsonWithOutImage(),
            myUsersApp_Provider.userApp.token.toString(),
            context);

        setState(() {
          beginSave = false;
        });
      }
    } catch (exp) {
      print(exp.toString());
      print('error');
    } finally {
      await Future.delayed(Duration(microseconds: 500));

      beginSave = false;

      generalProvider.setViewBannerItemModelAddEdit(
          0, BannerItemModel.fromMapID('', BannerItemModel.staticToJsonID()));
    }
  }
}

class CompoModel {
  int id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}

class AddImageButtons extends StatelessWidget {
  final int lengthType;
  const AddImageButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFFB9BCBE)),
              borderRadius: BorderRadius.circular(8),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 12,
                offset: Offset(-3, 4),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x07000000),
                blurRadius: 22,
                offset: Offset(-14, 17),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x05000000),
                blurRadius: 30,
                offset: Offset(-31, 38),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 35,
                offset: Offset(-56, 68),
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x00000000),
                blurRadius: 39,
                offset: Offset(-87, 107),
                spreadRadius: 0,
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${lengthType} صور ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 16,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                // clipBehavior: Clip.antiAlias,
                // decoration: BoxDecoration(),
                child: SvgPicture.asset(
                  ImageLinksConstant.addImageslist,
                  color: Colors.green,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Text('قم باختيار صور تبين كل جوانب السيارة'),
            ),
          ],
        ),
      ],
    );
  }
}

class AddImageContainer extends StatelessWidget {
  const AddImageContainer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: ColorsConstant.whiteWithGray),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(ImageLinksConstant.addImageIcon),
              Text(
                "العناصر المضافة سوف تظهر هنا",
                style: TextStyle(color: ColorsConstant.graniteGray),
              )
            ],
          ),
        ),
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: Text("الصور: 0/10",
              style: TextStyle(color: ColorsConstant.graniteGray)),
        )
      ],
    );
  }
}
