import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/pages/aaaMapPage/search/widget/categroy_search_widget.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';
//https://www.youtube.com/watch?v=9v44lAagZCI
//https://medium.com/@fernnandoptr/how-to-get-users-current-location-address-in-flutter-geolocator-geocoding-be563ad6f66a
//get location
//open map in flutter
//https://codelabs.developers.google.com/codelabs/google-maps-in-flutter#2
//https://www.youtube.com/watch?v=LnZyorDeLmQ
//https://medium.com/@hello_chirag/integrating-google-maps-in-a-flutter-app-a-step-by-step-guide-8f1e2cc4fcc0
//https://www.youtube.com/watch?v=EYcslTjRqCY     set image in marker
//lunch whatsaap mobile
//https://www.youtube.com/watch?v=gU7ZxYN03fU
class CompoModel {
  String id;
  String name;
  @override
  String toString() {
    return '$id $name';
  }

  CompoModel(this.id, this.name);
}


class CreateMarketAddInfoScreen extends StatefulWidget {
  const CreateMarketAddInfoScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketAddInfoScreen> createState() =>
      _CreateMarketAddInfoScreenState();
}

class _CreateMarketAddInfoScreenState extends State<CreateMarketAddInfoScreen> {
  final TextEditingController _StoresMob=TextEditingController();
  final TextEditingController _StoresFB=TextEditingController();
  final TextEditingController _StoresGovernorate=TextEditingController();



  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;
  List<CompoModel> ListGovermante=[];
  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode=0;
  @override
  void initState() {
    super.initState();
    // ListGovermante = [CompoModel('select', "select")];
    ListGovermante = [(CompoModel('بغداد', 'بغداد'))];
    ListGovermante.add(CompoModel('البصرة', 'البصرة'));
    ListGovermante.add(CompoModel('نينوى', 'نينوى'));
    ListGovermante.add(CompoModel('أربيل', 'أربيل'));
    ListGovermante.add(CompoModel('النجف', 'النجف'));
    ListGovermante.add(CompoModel('ذي قار', 'ذي قار'));
    ListGovermante.add(CompoModel('كركوك', 'كركوك'));
    ListGovermante.add(CompoModel('الأنبار', 'الأنبار'));
    ListGovermante.add(CompoModel('ديالى', 'ديالى'));
    ListGovermante.add(CompoModel('المثنى', 'المثنى'));
    ListGovermante.add(CompoModel('القادسية', 'القادسية'));
    ListGovermante.add(CompoModel('ميسان', 'ميسان'));
    ListGovermante.add(CompoModel('واسط', 'واسط'));
    ListGovermante.add(CompoModel('صلاح الدين', 'صلاح الدين'));
    ListGovermante.add(CompoModel('دهوك', 'دهوك'));
    ListGovermante.add(CompoModel('السليمانية', 'السليمانية'));
    ListGovermante.add(CompoModel('بابل', 'بابل'));
    ListGovermante.add(CompoModel('كربلاء', 'كربلاء'));
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());
    _StoresMob.text = storeModel.StoreMob1WhatsApp.toString();
    _StoresFB.text = storeModel.StoreFacebookURL.toString();
    _StoresGovernorate.text = storeModel.StoreGovernorate.toString();
    AddEditMode = generalProvider.viewStoresModelAddEdit;
    checkStatus();
  }

  Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      if(_StoresMob.text.isNotEmpty &&_StoresFB.text.isNotEmpty &&_StoresGovernorate.text.isNotEmpty     ){
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
         }else{
            globalKeyStatusForm_Provider.setKeyFormStateGK(false);
            }
    });

  }




  List<Widget> get BuildGovermanteWid {



    List<Widget> LWb = [];
    ListGovermante.forEach((element) {
      Widget Wb = GestureDetector(
        onTap: () {
          setState(() {
            _StoresGovernorate.text = element.name.toString();
            storeModel.StoreGovernorate =element.id.toString();


            Navigator.pop(context);
          });
        },
        child: MyDepartmentContainer(
            text: element.name.toString(),
            itsSelect: element.id.toString()==  storeModel.StoreGovernorate.toString(),
            icon:'assets/juhacarimg/car.png'),
      );
      LWb.add(Wb);
    });
    return LWb;
  }



  @override
  Widget build(BuildContext context) {
    return
      Form(
        onChanged: () {
          setState(() {
            print('from form ${keyFS.currentState!.validate()}');
            globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
            storeModel.StoreMob1WhatsApp = _StoresMob.text;
            storeModel.StoreFacebookURL = _StoresFB.text;
            storeModel.StoreGovernorate = _StoresGovernorate.text;
            if(AddEditMode==1){
              storeModel.photoF = generalProvider.storesModel.photoF;

            }



            generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);
          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child: Column(
        children: [
          const SizedBox(
            height: 32,
          ),
          const TextTitleDescription(title:  "إضافة وسائل اتصال",description: "قم باضافة وسائل اتصال ليتمكن الناس من التواصل معك"),
          const SizedBox(height: 20,),
            TextFiledContainer(title: "رقم الهاتف", label: "0780000000",icon:
          CircleAvatar(
            radius: 14,
            backgroundColor: Colors.grey,
            child: Icon(
              Icons.call, color: Colors.white, size: 18,),
          ),
            maxLines: 1,
            controller: _StoresMob,

            onTap: (){

            },
          ),
            TextFiledContainer(
            title: "رابط متجرك على فيس بوك", label: "www.facebook.com",icon: Icon(
            Icons.facebook, color: Colors.grey, size: 30,),
              maxLines: 1,
              controller: _StoresFB,
              onTap: (){


              },
          ),
          const TextTitleDescription(title:  "تحديد المحافظة",description: "حدد موقع متجرك"),
          const SizedBox(height: 20,),
          TextFiledContainer(title: "المحافظة", label: "مقر المتجر",icon:
          CircleAvatar(
            radius: 14,
            backgroundColor: Colors.grey,
            child: Icon(
              Icons.home, color: Colors.white, size: 18,),
          ),
            maxLines: 1,
            controller: _StoresGovernorate,

            onTap: (){
              showModalBottomSheet(
                isDismissible: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                context: context,
                builder: (context) {
                  return FractionallySizedBox(
                    heightFactor: 0.8,
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: 30,
                          height: 5,
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width:
                              MediaQuery.of(context).size.width * 0.10,
                            ),
                            const Text(
                              " في اي محافظة يقع متجرك ؟",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                            IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon:
                                const Icon(Icons.arrow_forward_rounded))
                          ],
                        ),
                        const Divider(
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:BuildGovermanteWid,
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.4,
                        ),
                      ],
                    ),
                  );
                },
                isScrollControlled: true,
              );

            },
          ),




        ],
            ),
      );
  }
}



class TextTitleDescription extends StatelessWidget {
  final String? title;
  final String? description;
  const TextTitleDescription({Key? key,this.title,this.description}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child:   Text(
           title!.toString(),
            textDirection: TextDirection.rtl,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            description!.toString(),
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: ColorsConstant.graniteGray,
                fontWeight: FontWeight.normal,
                fontSize: 20),
          ),
        )
      ],
    );
  }
}


class TextFiledContainer extends StatefulWidget {
  final String title;
  final String label;
  final int maxLines;
  final Function onTap;
  final TextEditingController? controller;
  final bool isReadOnly;
    final Widget? icon;
  const TextFiledContainer({Key? key,  this.title="",this.label="", required this.onTap,this.isReadOnly=false,this.controller, required this.maxLines, this.icon }) : super(key: key);

  @override
  State<TextFiledContainer> createState() => _TextFiledContainerState();
}

class _TextFiledContainerState extends State<TextFiledContainer> {
  bool isCheck = false;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();

    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    super.dispose();
    _focus.removeListener(_onFocusChange);
    _focus.dispose();
  }

  void _onFocusChange() {
    setState(() {
      isCheck=_focus.hasFocus;
    });
    debugPrint("Focus: ${_focus.hasFocus.toString()}");
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.bottomRight,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child:   Text(widget.title,  textDirection: TextDirection.rtl,
              style: const TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold)
          ),
        ),
        Container(
          height: 56 + ( (widget.maxLines-1) * 30) + (widget.maxLines>1?(((1/widget.maxLines-1)*widget.maxLines-1)+30):1),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
              border: Border.all(
                  color: (isCheck)
                      ? ColorsConstant.blue
                      : ColorsConstant.graniteGray3,
                  width: 1.2),
              borderRadius: BorderRadius.circular(10)),
          child:

          Row(
            children: [
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child:
                  TextFormField(
                    readOnly: widget.isReadOnly,
                    focusNode: _focus,

                    controller: widget.controller,

                    onTap: () {
                      widget.onTap();


                    },

                    maxLines: widget.maxLines,

                    decoration: InputDecoration(
                      focusColor: Colors.white,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10.0),
                      ),

                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(10)),

                      labelText:widget.label,

                      //make hint text
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    validator: _validateTitleStore,

                  ),
                ),
              ),
             Container(
                  margin: const EdgeInsets.only(right: 5,),
                  child: Row(children: [
                    Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      color: Colors.grey,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      child: widget.icon)

                  ],)
             )
            ],
          ),
        ),
      ],
    );
  }
  String? _validateTitleStore(String? Name) {
    // Add the following line to set focus to the email field
    // if (Name!.isEmpty) _nameFocusNode.requestFocus();
    // 2
    if (Name!.isEmpty){

      // final globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
      // print(widget.keyFGK.currentState!.validate());
      // globalKeyStatusForm_Provider.setGkeyFormState(widget.keyFGK);
      return 'املئ الحقل';
    }else{
      return null;
    }


    // 4

  }
}
// class TextFiledContainer extends StatefulWidget {
//   final String title;
//   final String label;

//
//   const TextFiledContainer({Key? key, this.title = "", this.label = "",this.icon})
//       : super(key: key);
//
//   @override
//   State<TextFiledContainer> createState() => _TextFiledContainerState();
// }
//
// class _TextFiledContainerState extends State<TextFiledContainer> {
//   bool isCheck = false;
//   final FocusNode _focus = FocusNode();
//
//   @override
//   void initState() {
//     super.initState();
//     _focus.addListener(_onFocusChange);
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     _focus.removeListener(_onFocusChange);
//     _focus.dispose();
//   }
//
//   void _onFocusChange() {
//     setState(() {
//       isCheck = _focus.hasFocus;
//     });
//     debugPrint("Focus: ${_focus.hasFocus.toString()}");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           alignment: Alignment.bottomRight,
//           margin: const EdgeInsets.symmetric(horizontal: 20),
//           child: Text(widget.title,
//               textDirection: TextDirection.rtl,
//               style: const TextStyle(
//                   fontSize: 18,
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold)),
//         ),
//         Container(
//           height: 56,
//           margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//
//           decoration: BoxDecoration(
//               border: Border.all(
//                   color: (isCheck)
//                       ? ColorsConstant.blue
//                       : ColorsConstant.graniteGray3,
//                   width: 1.2),
//               borderRadius: BorderRadius.circular(10)),
//           child: Row(
//             children: [
//
//               Expanded(child: Directionality(
//                 textDirection: TextDirection.rtl,
//                 child: TextFormField(
//                   style: const TextStyle(
//                       fontSize: 20
//                   ),
//                   focusNode: _focus,
//
//                   onTap: () {
//
//
//                   },
//                   maxLines: 1,
//                   decoration: InputDecoration(
//                     focusColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderSide: BorderSide.none,
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//
//                     focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide.none,
//                         borderRadius: BorderRadius.circular(10)),
//
//                     hintText: widget.label,
//
//
//                     //make hint text
//                     hintStyle: TextStyle(
//                       color: Colors.grey.withOpacity(0.3),
//                       fontSize: 18,
//                       height: 3.4,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),
//               )),
//               Container(
//                   margin: const EdgeInsets.only(right: 5,),
//                   child: Row(children: [
//                     Container(
//                       width: 1,
//                       margin: const EdgeInsets.symmetric(vertical: 8),
//                       color: Colors.grey,
//                     ),
//                     Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 5),
//                       child: widget.icon)
//
//                   ],)
//               ),
//
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

