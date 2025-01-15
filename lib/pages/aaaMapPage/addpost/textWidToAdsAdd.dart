import 'package:flutter/material.dart';


class TextFieldContainerGPT extends StatefulWidget {
  final String title;
  final String label;
  final int maxLines;
  final int maxLength;
  final VoidCallback onTap;
  final String inputType;
  final TextEditingController? controller;
  final bool isReadOnly;
  final bool isRequired;
  final bool? itsNotVaild; // Made optional

  const TextFieldContainerGPT({
    Key? key,
    this.title = "",
    this.label = "",
    required this.onTap,
    this.isReadOnly = false,
    this.controller,
    required this.maxLines,
    required this.maxLength,
    required this.inputType,
    required this.isRequired,
    this.itsNotVaild,
  }) : super(key: key);

  @override
  State<TextFieldContainerGPT> createState() => _TextFieldContainerGPTState();
}

class _TextFieldContainerGPTState extends State<TextFieldContainerGPT> {

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty)
          Container(
            alignment: Alignment.bottomRight,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: widget.title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  if (widget.itsNotVaild != null && widget.itsNotVaild == true)
                    TextSpan(
                      text: '* املئ الحقل',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ],
              ),
              textDirection: TextDirection.rtl,
            )
          ),
        Container(
          height: (widget.label.isEmpty?46:56)
              +
              ((widget.maxLines - 1) * 30) +
              (widget.maxLines > 1 ? (((1 / widget.maxLines - 1) * widget.maxLines - 1) + 30) : 1),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.blue,// isFocused ? : Colors.grey,
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              readOnly: widget.isReadOnly,
              controller: widget.controller,
              onTap: widget.onTap,
              maxLines: widget.maxLines,
              maxLength: widget.maxLength,
              keyboardType: widget.inputType == 'number'
                  ? const TextInputType.numberWithOptions(decimal: true)
                  : TextInputType.text,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (value) {
                if (!widget.isReadOnly && widget.inputType == 'String') {
                  Navigator.pop(context);
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
                // labelText: widget.label.isEmpty?null:widget.label,
                // hintStyle: const TextStyle(
                //   color: Colors.grey,
                //   fontSize: 12,
                //   fontWeight: FontWeight.w400,
                // ),
              ),
              validator: widget.isRequired ? _validateInput : null,
            ),
          ),
        ),
      ],
    );
  }

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'املئ الحقل';
    }
    return null;
  }
}


class TextFieldContainerWithFoucs extends StatefulWidget {
  final String title;
  final String label;
  final int maxLines;
  final VoidCallback onTap;
  final String inputType;
  final TextEditingController? controller;
  final bool isReadOnly;
  final bool isRequired;
  final FocusNode focusNode;

  const TextFieldContainerWithFoucs({
    Key? key,
    this.title = "",
    this.label = "",
    required this.onTap,
    this.isReadOnly = false,
    this.controller,
    required this.maxLines,
    required this.inputType,
    required this.isRequired,
    required this.focusNode,
  }) : super(key: key);

  @override
  State<TextFieldContainerWithFoucs> createState() => _TextFieldContainerWithFoucsState();
}

class _TextFieldContainerWithFoucsState extends State<TextFieldContainerWithFoucs> {
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_handleFocusChange);
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() {
      isFocused = widget.focusNode.hasFocus;
    });

    if (widget.focusNode.hasFocus && widget.controller != null) {
      widget.controller!.selection = TextSelection(
        baseOffset: 0,
        extentOffset: widget.controller!.text.length,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty)
          Container(
            alignment: Alignment.bottomRight,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              widget.title,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        Container(
          height: 56 +
              ((widget.maxLines - 1) * 30) +
              (widget.maxLines > 1 ? (((1 / widget.maxLines - 1) * widget.maxLines - 1) + 30) : 1),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: isFocused ? Colors.blue : Colors.grey,
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
              readOnly: widget.isReadOnly,
              focusNode: widget.focusNode,
              controller: widget.controller,
              onTap: widget.onTap,
              maxLines: widget.maxLines,
              keyboardType: widget.inputType == 'number'
                  ? const TextInputType.numberWithOptions(decimal: true)
                  : TextInputType.text,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (value) {
                if (!widget.isReadOnly && widget.inputType == 'String') {
                  Navigator.pop(context);
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: widget.label,
                hintStyle: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              validator: widget.isRequired ? _validateInput : null,
            ),
          ),
        ),
      ],
    );
  }

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'املئ الحقل';
    }
    return null;
  }
}



// class TextFiledContainer extends StatefulWidget {
//   final String title;
//   final String label;
//   final int maxLines;
//   final Function onTap;
//   final String TypeInput;
//   final TextEditingController? controller;
//   final bool isReadOnly;
//   final bool itsRequerd;
//   const TextFiledContainer({Key? key,  this.title="",this.label="", required this.onTap,this.isReadOnly=false,this.controller, required this.maxLines, required this.TypeInput, required this.itsRequerd }) : super(key: key);
//
//   @override
//   State<TextFiledContainer> createState() => _TextFiledContainerState();
// }
//
// class _TextFiledContainerState extends State<TextFiledContainer> {
//   bool isCheck = false;
//   FocusNode _focus = FocusNode();
//
//   @override
//   void initState() {
//     super.initState();
//     _focus.addListener(_onFocusChange);
//   }
//
//   @override
//   void dispose() {
//     _focus.removeListener(_onFocusChange);
//     _focus.dispose();
//     super.dispose();
//   }
//
//   void _onFocusChange() {
//     setState(() {
//       isCheck=_focus.hasFocus;
//     });
//     debugPrint("Focus: ${_focus.hasFocus.toString()}");
//     if(_focus.hasFocus==true){
//       widget.controller!.selection = TextSelection(
//         baseOffset: 0,
//         extentOffset: widget.controller!.text.length,
//       );
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         if(widget.title.isNotEmpty)
//           Container(
//             alignment: Alignment.bottomRight,
//             margin: const EdgeInsets.symmetric(horizontal: 20),
//             child:   Text(widget.title,  textDirection: TextDirection.rtl,
//                 style: const TextStyle(
//                     fontSize: 20,
//                     color: Colors.black,
//                     fontWeight: FontWeight.bold)
//             ),
//           ),
//         Container(
//           height: 56 + ( (widget.maxLines-1) * 30) + (widget.maxLines>1?(((1/widget.maxLines-1)*widget.maxLines-1)+30):1),
//           margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           decoration: BoxDecoration(
//               border: Border.all(
//                   color: (isCheck)
//                       ? ColorsConstant.blue
//                       : ColorsConstant.graniteGray3,
//                   width: 1.2),
//               borderRadius: BorderRadius.circular(10)),
//           child: Directionality(
//             textDirection: TextDirection.rtl,
//             child:
//             TextFormField(
//               // autofocus: false,
//               readOnly: widget.isReadOnly,
//               focusNode: _focus,
//
//               controller: widget.controller,
//
//               onTap: () {
//                 widget.onTap();
//
//
//               },
//
//               maxLines: widget.maxLines,
//
//               keyboardType:widget.TypeInput=='number'? TextInputType.numberWithOptions(decimal: true):TextInputType.text,
//               textInputAction:TextInputAction.done,
//               onFieldSubmitted: (asd){
//                 print(asd);
//                 if(  widget.isReadOnly==false && widget.TypeInput=='String'){
//                   Navigator.pop(context);
//                 }
//               },
//               decoration: InputDecoration(
//                 focusColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderSide: BorderSide.none,
//                   borderRadius: BorderRadius.circular(10.0),
//                 ),
//
//                 focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide.none,
//                     borderRadius: BorderRadius.circular(10)),
//
//                 labelText:widget.label,
//
//                 //make hint text
//                 hintStyle: const TextStyle(
//                   color: Colors.grey,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               validator:widget.itsRequerd==true? _validateTitleStore:null,
//
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//   String? _validateTitleStore(String? Name) {
//     // Add the following line to set focus to the email field
//     // if (Name!.isEmpty) _nameFocusNode.requestFocus();
//     // 2
//     if (Name!.isEmpty){
//
//       // final globalKeyStatusForm_Provider = Provider.of<GlobalKeyStatusForm_Provider>(context, listen: false);
//       // print(widget.keyFGK.currentState!.validate());
//       // globalKeyStatusForm_Provider.setGkeyFormState(widget.keyFGK);
//       return 'املئ الحقل';
//     }else{
//       return null;
//     }
//
//
//     // 4
//
//   }
// }
