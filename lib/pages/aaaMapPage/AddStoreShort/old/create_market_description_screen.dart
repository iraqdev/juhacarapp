import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/StoresModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/provider/GlobalKeyStatusForm_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';



class CreateMarketDescriptionScreen extends StatefulWidget {
  const CreateMarketDescriptionScreen({Key? key}) : super(key: key);

  @override
  State<CreateMarketDescriptionScreen> createState() =>
      _CreateMarketDescriptionScreenState();
}

class _CreateMarketDescriptionScreenState
    extends State<CreateMarketDescriptionScreen> {

  final TextEditingController _StoresDiscrp=TextEditingController();


  final GlobalKey<FormState> keyFS = GlobalKey<FormState>();
  late MyUsersApp_Provider myUsersApp_Provider;
  late GeneralProvider_provider generalProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  late StoresModel storeModel = StoresModel.fromMap(StoresModel.staticToJsonID());
  late GlobalKeyStatusForm_Provider globalKeyStatusForm_Provider ;

  // print(widget.keyFGK.currentState!.validate());
  int AddEditMode=0;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
    generalProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
    gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    storeModel = StoresModel.fromMap(generalProvider.storesModel.toJsonID());
    _StoresDiscrp.text = storeModel.DescriptionStore.toString();
    AddEditMode = generalProvider.viewStoresModelAddEdit;
    checkStatus();
  }

  Future<void> checkStatus()async {
    Future.delayed(Duration(milliseconds: 500),(){
      if(_StoresDiscrp.text.trim().isNotEmpty){
        globalKeyStatusForm_Provider.setKeyFormStateGK(true);
      }else{
        globalKeyStatusForm_Provider.setKeyFormStateGK(false);
      }
    });

  }
  @override
  Widget build(BuildContext context) {
    return
      Form(
        onChanged: () {
          setState(() {
            print('from form ${keyFS.currentState!.validate()}');
            globalKeyStatusForm_Provider.setKeyFormStateGK(keyFS.currentState!.validate());
            storeModel.DescriptionStore = _StoresDiscrp.text;
            if(AddEditMode==1){
              storeModel.photoF = generalProvider.storesModel.photoF;

            }



            generalProvider.setViewStoresModelAddEdit(AddEditMode, storeModel);
          });
        },
        // <-- Add this widget. (Don't forget to close it!)
        autovalidateMode: AutovalidateMode.onUserInteraction, // <-- Add this line
        key: keyFS, //

        child:
        Column(
          children: [
            const SizedBox(
              height: 32,
            ),
            const TextTitleDescription(),
            TextFiledContainer(
                maxLines: 4,
                controller: _StoresDiscrp,

                title: "اوصف المتجر",label: "وصف نشاطك التجاري",onTap: (){


            }),
              // DescriptionText(),
            // SizedBox(
            //   height: MediaQuery.of(context).size.height * 0.33,
            // ),
            // const MyCustomStep(index: 2),
          ],
        ),
      );
  }
}

class TextTitleDescription extends StatelessWidget {
  const TextTitleDescription({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: const Text(
            "إضافة وصف",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.centerRight,
          child: Text(
            "اكتب وصفا مناسبا لمتجرك لتخبر الناس عن نشاطك التجاري",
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
  const TextFiledContainer({Key? key,  this.title="",this.label="", required this.onTap,this.isReadOnly=false,this.controller, required this.maxLines }) : super(key: key);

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
              textInputAction:TextInputAction.done,
              maxLines: widget.maxLines,
              keyboardType: TextInputType.text,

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

// class DescriptionText extends StatelessWidget {
//   const DescriptionText({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           alignment: Alignment.centerRight,
//           margin: const EdgeInsets.symmetric(horizontal: 20),
//           child: const Text("وصف المتجر",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20)),
//         ),
//         const BigTextFiledQuestionContainer()
//       ],
//     );
//   }
// }
//
// class MyCustomStep extends StatelessWidget {
//   final int index;
//
//   const MyCustomStep({Key? key, this.index = 1}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//         textDirection: TextDirection.rtl,
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 10),
//           child: Row(children: [
//             ContainerStep(isActive: index > 0),
//             ContainerStep(isActive: index > 1),
//             ContainerStep(isActive: index > 2),
//             ContainerStep(isActive: index > 3),
//           ]),
//         ));
//   }
// }
//
// class ContainerStep extends StatelessWidget {
//   final bool isActive;
//
//   const ContainerStep({Key? key, this.isActive = false}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//         child: Container(
//       margin: const EdgeInsets.all(1),
//       height: 6,
//       decoration: BoxDecoration(
//         color: (isActive) ? Colors.blue : Colors.grey,
//         borderRadius: BorderRadius.circular(10),
//       ),
//     ));
//   }
// }
//
// class BigTextFiledQuestionContainer extends StatelessWidget {
//   const BigTextFiledQuestionContainer({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//
//
//         padding: EdgeInsets.zero,
//         margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//         decoration: BoxDecoration(
//
//             border:
//             Border.all(color: ColorsConstant.graniteGray3, width: 1.2),
//             borderRadius: BorderRadius.circular(10)),
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: TextFormField(
//
//             maxLines: 4,
//             decoration: InputDecoration(
//
//               focusColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderSide: BorderSide.none,
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//
//               focusedBorder: const OutlineInputBorder(
//                 borderSide: BorderSide.none,
//               ),
//
//               hintText: "اوصف نشاطك التجاري",
//
//               //make hint text
//               hintStyle: const TextStyle(
//                 color: Colors.grey,
//                 fontSize: 16,
//
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//           ),
//         ));
//   }
// }
