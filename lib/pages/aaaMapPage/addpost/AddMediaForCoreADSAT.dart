import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:juhacar/FunServices/ImageVideoSelectServices.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/PermissionHelper/PermissionScreen.dart';
import 'package:juhacar/PermissionHelper/permission_helper.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMediaTable.dart';
import 'package:juhacar/model/juhacarModels/MetaDataModel.dart';
import 'package:juhacar/provider/GCoreMainProvider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import 'MediaOfCore/ListViewMedia.dart';
import 'package:uuid/uuid.dart';
class AddMediaForCoreADSAllType extends StatefulWidget {
  const AddMediaForCoreADSAllType({Key? key}) : super(key: key);

  @override
  State<AddMediaForCoreADSAllType> createState() => _AddMediaForCoreADSAllTypeState();
}

class _AddMediaForCoreADSAllTypeState extends State<AddMediaForCoreADSAllType> {

  late CoreMainModel coreMainModelFormData ;
  late CoreMainModel coreMainModelFormDataFix ;
  String pageKey='coreStage';

  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GCoreMainProvider gCoreMainProvider;
  // late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  // late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  // late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  // late SettingSchemaModel settingSchemaModel;// = SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID());
  // List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  //
  // Map<String,List<AValuePropertyForAllAppModel>> mapListAValuePropertyForAll =  {};
  // List<SettingSchemaDetailsModel> listSettingSchemaDetailsModel = [];
  int ind=0;

  String token='';
  int AddEditMode = 0;

  @override
  void initState() {

    try{
      myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
      token = myUsersApp_Provider.userApp.token.toString();
      generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
      coreMainModelFormData         = generalProvider.coreMainModel;
      coreMainModelFormDataFix         = generalProvider.coreMainModelFix;
      gCoreMainProvider = Provider.of<GCoreMainProvider>(context, listen: false);
      AddEditMode = generalProvider.viewCoreMainModelAddEdit;
      // gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
      // globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
      // ListDepartment = gSpecialLocalDataProvider.listSettingDepartmentModel.toList();
      // storeModel = StoresModel.fromMap(gSpecialLocalDataProvider.storesModel.toJsonID());

      // SettingDepartmentModel settingDepartmentModel = storeModel.ListDepartmentActive![0];// SettingDepartmentModel.fromMap();
      // ListCategories = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((Categorie) => Categorie.DepartmentId.toString().trim()==settingDepartmentModel.Department.toString()).toList();

      // settingSchemaModel            = gSpecialLocalDataProvider.ListSettingSchemaModel.firstWhere((element) => (element.CategurayId == coreMainModelFormData.CategoryId.toString() && element.OperationId == 'supply' && element.SchemaStatus=='Ready'),  orElse: () => SettingSchemaModel.fromMap(SettingSchemaModel.staticToJsonID()));
      // lATitlePropertyForAllAppModel = gSpecialLocalDataProvider.lATitlePropertyForAllAppModel;
      // // lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.lAValuePropertyForAllAppModel;
      // mapListAValuePropertyForAll   = gSpecialLocalDataProvider.mapListAValuePropertyForAll;

    }catch(exp){
      print('add media ${exp.toString()}');
    }
    super.initState();


  }





  @override
  void dispose() {
 
    print('dispose');
    super.dispose();
//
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
  @override
  Widget build(BuildContext context) {
    // Future.delayed(Duration(milliseconds: 10),(){
    //   print('loaderTest  = $loaderTest');
    //   if(loaderTest==2){
    //     _showOverlay();
    //   }
    // });
    return   SingleChildScrollView(
      child: Column(
        children:   [


          ListViewMedia(coreMainModelFormData: coreMainModelFormData,onClear: (CoreMediaTable coreMediaTable)async {

                     await   RemoveMediaFrom(coreMediaTable);
          }),
       if(AddEditMode==2)
          InkWell(onTap:()async{


            bool granted =await PermissionHelper.requestPhotosPermission(context);
            if(granted){
              if(coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Video').toList().length==0)
                MypickImage(context,'Video','Video');

            }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
            }
          },child: AddVideoButtons(lengthType: coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Video').toList().length,)),


          if(AddEditMode==2)
          InkWell(onTap:()async{

            bool granted =await PermissionHelper.requestPhotosPermission(context);
            if(granted){
              if(coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Reels').toList().length==0)
                MypickImage(context,'Video','Reels');


            }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
            }

          },child: AddReelsButtons(lengthType: coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Reels').toList().length,)),


          InkWell(onTap:()async{

            bool granted =await PermissionHelper.requestPhotosPermission(context);
            if(granted){
              if(coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Image').toList().length<5)
                MypickImage(context,'Image','Image');


            }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
            }
          },child: AddImageButtons(lengthType: coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Image').toList().length,)),


          InkWell(onTap:()async{


            bool granted =await PermissionHelper.requestPhotosPermission(context);
            if(granted){
              if(coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Panorama').toList().length==0)
                MypickImage(context,'Image','Panorama');

            }else{
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  PermissionAndroidPage()));
            }

          },child: AddPanoramaButtons(lengthType: coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Panorama').toList().length,)),

          const SizedBox(
            height: 150,
          ),
        ],
      ),
    );
  }
  final picker = ImagePicker();
  int loaderTest=0;
  Future MypickImage(BuildContext context,String MediaType,String ViewerType) async {
    setState(() {
      loaderTest=1;
    });
    print('loaderTest 1');
    print(DateTime.now());
    print(loaderTest);
     late var  pickedFile;

        try{
          if(MediaType=='Video'){
            pickedFile = await picker.pickVideo(source: ImageSource.gallery);//panorama

          }else{
            if(ViewerType=='Panorama'){
              pickedFile = await picker.pickImage(source: ImageSource.gallery);//panorama
            }else{
              pickedFile = await picker.pickMultiImage(
                  imageQuality: 100, // To set quality of images
                  maxHeight: 1280, // To set maxheight of images that you want in your app
                  maxWidth: 1280);//panorama
            }
          }


          if (pickedFile != null) {
            setState(() {
              loaderTest=2;
            });
            _showOverlay();
            if(MediaType=='Image'  && ViewerType=='Image'){
              List<XFile> xfilePick = pickedFile;

              // if atleast 1 images is selected it will add
              // all images in selectedImages
              // variable so that we can easily show them in UI
              if (xfilePick.isNotEmpty) {
                if(xfilePick.length + coreMainModelFormData.ListMedia!.where((element) => element.ViewerType=='Image').toList().length>4) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('اكثر من المسموح')));
              return;
            }
            bool itsAllImage=true;
                for (var i = 0; i < xfilePick.length; i++) {
                  final MetaDataModel metaDataModel = await getImageMetadata(context,xfilePick[i].path);
                  if(metaDataModel.checkAspectRatio==1){
                    await selectedMedia(context,MediaType,ViewerType, xfilePick[i].path,metaDataModel);
                  }else{
                    itsAllImage=false;
                  }
                }
                if(itsAllImage==false){
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('بعض الصور غير صحيحة')));
                }
              }else{
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لم تقم باختيار اي شيء')));
              }


            }else if(ViewerType=='Panorama'){

              ///add check
              final MetaDataModel metaDataModel = await getImageMetadata(context,pickedFile.path);
              if(metaDataModel.checkAspectRatio==2){


               await  selectedMedia(context,MediaType,ViewerType,pickedFile.path,metaDataModel);
              }else{
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('الصورة ليست بانوراما')));
              }


            }else{

              final MetaDataModel metaDataModel = await getVideoMetadata(pickedFile.path);

              if(metaDataModel.checkAspectRatio==0) return;

              if(ViewerType=='Video' && metaDataModel.checkAspectRatio!=1) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لم تقم باختيار فديو')));
                return;
              }
              if(ViewerType=='Reels' && metaDataModel.checkAspectRatio!=2) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لم تقم باختيار رييلز')));
                return;
              }
             await  selectedMedia(context,MediaType,ViewerType,pickedFile.path,metaDataModel);
            }


          } else {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Nothing is selected')));
          }
        }catch(exp){
          ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(exp.toString())));
        }finally{
          setState(() {
            loaderTest=0;
          });
          _removeOverlay();
        }



  }
  Future<void> selectedMedia(BuildContext context,String MediaType,String ViewerType,String pathFS, MetaDataModel metaDataModel)  async{


    try{
      File? _photo = File(pathFS);

      var uuid = Uuid();


        ind++;
        CoreMediaTable coreMediaTable = new CoreMediaTable.fromMap(CoreMediaTable.staticToJsonID());
        coreMediaTable.id = uuid.v4();
        coreMediaTable.UserId=coreMainModelFormData.UserId;//edit for current user
        coreMediaTable.StoreId=coreMainModelFormData.StoreId;
        coreMediaTable.CoreId=coreMainModelFormData.id;
        coreMediaTable.Index=ind;
        coreMediaTable.Title = coreMainModelFormData.Title.toString();
        coreMediaTable.Description = coreMainModelFormData.Description.toString();
        coreMediaTable.MediaPath =  metaDataModel;

        coreMediaTable.Repeat =0 ;
        coreMediaTable.MediaType = MediaType;//'Video';//Image,Video
        coreMediaTable.ViewerType =ViewerType;// 'Video';//Image,Video,Reels,panorama_viewer

        coreMediaTable.aspectRatio =metaDataModel.aspectRatio;
        coreMediaTable.heightMedia=metaDataModel.heightMedia;
        coreMediaTable.widthMedia=metaDataModel.widthMedia;
        coreMediaTable.durationMedia=metaDataModel.durationMedia;
        coreMediaTable.sizeMedia=metaDataModel.sizeMedia;

        coreMediaTable.DateUpload =DateTime.now() ;
        coreMediaTable.DateReleas =DateTime.now() ;
        coreMediaTable.DateExpired =DateTime.now() ;
        coreMediaTable.Status_Show ='Offline' ;//Online//
        coreMediaTable.Number_Views =0 ;
        coreMediaTable.Number_Like = 0 ;
        if(AddEditMode==1) {
          print('AddEditMode for media is $AddEditMode');
          coreMediaTable.photoF = _photo;
          coreMediaTable.AddEditMode = 1;
          coreMainModelFormData.ListMedia!.add(coreMediaTable);

        }else{
          coreMediaTable.photoF = null;
          coreMediaTable.AddEditMode = 2;

          try{
            setState(() {
              loaderTest=2;
            });

            List<Map<String,dynamic>>   lImagePath=[];
              lImagePath.add(
                {
                "blop":coreMediaTable.MediaPath!.mainBase64,
                "blopthumbnail": coreMediaTable.MediaPath!.thumbnailBase64,
                "filename": coreMediaTable.MediaPath!.filename,
                "mime": coreMediaTable.MediaPath!.mime,
                "filesize": coreMediaTable.MediaPath!.filesize,
                "ViewerType":coreMediaTable.ViewerType,
                'coreornot':true
                }
                );
              bool IsAdded =await mDbBasicInfoFun.addElementsToDocFun(CoreMainModel.staticNameCollection(), coreMainModelFormData.id.toString(),CoreMainModel.ListMediaFN(),coreMediaTable.toJsonID(),token,lImagePath,context,2);
              if(IsAdded){
                coreMediaTable.AddEditMode=2;
                coreMainModelFormData.ListMedia!.add(coreMediaTable);
                gCoreMainProvider.updateItem(context, pageKey,coreMainModelFormData);
                generalProvider.setViewCoreMainModelEdit(AddEditMode, coreMainModelFormData,CoreMainModel.fromMap(coreMainModelFormData.toJsonID()));
                print('Is add to List');
              }


          }catch(exp){
            print(exp.toString());
          }finally{
            setState(() {
              loaderTest=0;
            });
          }


        }



    }catch(exp){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(exp.toString())));
    }finally{
      setState(() {
        loaderTest=0;
      });

    }

  }
  MDbBasicInfoFun mDbBasicInfoFun = MDbBasicInfoFun();
  Future RemoveMediaFrom(CoreMediaTable coreMediaTable) async{
    try{
      setState(() {
        loaderTest=2;
      });

      if(coreMediaTable.AddEditMode==1){
        bool itsRemove = coreMainModelFormData.ListMedia!.remove(coreMediaTable);
        print(itsRemove);
      }else{
        List<String> lImagePath=[];
        lImagePath.add(coreMediaTable.MediaPath!.filename.toString());
        bool IsRemove =await mDbBasicInfoFun.removeElementsToDocFun(CoreMainModel.staticNameCollection(), coreMainModelFormData.id.toString(),CoreMainModel.ListMediaFN(),coreMediaTable.toJsonID(),token,lImagePath,context,2);
        if(IsRemove){
          bool IsRemoveList = coreMainModelFormData.ListMedia!.remove(coreMediaTable);
          gCoreMainProvider.updateItem(context,pageKey, coreMainModelFormData);
          generalProvider.setViewCoreMainModelEdit(AddEditMode, coreMainModelFormData,CoreMainModel.fromMap(coreMainModelFormData.toJsonID()));
          print('IsRemoveList');
          print(IsRemoveList);
        }

      }
    }catch(exp){
      print(exp.toString());
    }finally{
      setState(() {
        loaderTest=0;
      });
    }



  }


}






class AddVideoButtons extends StatelessWidget {
  final int lengthType;
  const AddVideoButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.00, -1.00),
              end: Alignment(0, 1),
              colors: [
                Color(0xFFCA60F1),
                Color(0xFF9930BE),
              ],
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child:
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                ' ${lengthType}  فيديو ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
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
                child: SvgPicture.asset(ImageLinksConstant.videoRecIcon,fit: BoxFit.cover,),//addVideo2Icon

              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Text('الفيديو يزيد من فرص انتشار منشورك'),
            ),
          ],
        ),
      ],);
  }
}

class AddReelsButtons extends StatelessWidget {
  final int lengthType;
  const AddReelsButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              end: Alignment(-0.99, -0.11),
              begin: Alignment(0.99, 0.11),
              colors: [
                Color(0xFFFE6267),
                Color(0xFFDF0C7A),
              ],
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child:
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${lengthType} ريلز ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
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
                child: SvgPicture.asset(ImageLinksConstant.recordIcon,color: Colors.white,fit: BoxFit.cover,),

              ),
            ],
          ),
        ),

      ],);
  }
}

// class SwitchContainerWithText extends StatelessWidget {
//   const SwitchContainerWithText({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 40,
//       margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//           border: Border.all(color: Colors.blue),
//           borderRadius: BorderRadius.circular(10)),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Switch.adaptive(
//             value: true,
//             onChanged: (v) {},
//             activeColor: Colors.blue,
//           ),
//           const Text("إضافة المنشور الى الريلز الخاص بك"),
//         ],
//       ),
//     );
//   }
// }

class AddImageButtons extends StatelessWidget {
  final int lengthType;
  const AddImageButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
            width: double.infinity,
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: ShapeDecoration(
            color: Colors.black,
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
          child:   Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '${lengthType} صور ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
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
                child: SvgPicture.asset(ImageLinksConstant.addImageslist,color: Colors.green, fit: BoxFit.cover,),

              ),
            ],
          ),

        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0,vertical: 6),
              child: Text('اربع صور كحد اعلى'),
            ),
          ],
        ),
      ],);
  }
}

class AddPanoramaButtons extends StatelessWidget {
  final int lengthType;
  const AddPanoramaButtons({Key? key, required this.lengthType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: ShapeDecoration(
            color: Colors.black,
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
          child:   Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                ' ${lengthType} بانوراما ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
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
                child: SvgPicture.asset(ImageLinksConstant.panoramaMedia,  fit: BoxFit.cover,),

              ),
            ],
          ),

        ),


      ],);
  }
}

class AddArchiveMediaButtons extends StatelessWidget {
  const AddArchiveMediaButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Column(children: [
        Container(
          width: double.infinity,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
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
          child:   Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'من الارشيف',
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
                child: SvgPicture.asset(ImageLinksConstant.archiveMedia , fit: BoxFit.cover,),

              ),
            ],
          ),

        ),


      ],);
  }
}

