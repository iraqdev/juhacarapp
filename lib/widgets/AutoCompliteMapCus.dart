import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';




class AutoComWithBottomSheetCus extends StatelessWidget {
  final String textProperty;
  final String TextAVAlue;
  final  Map<String,List<AValuePropertyForAllAppModel>> MapListAValuePropertyForAll ;
  final Function onselect;
  AutoComWithBottomSheetCus({
  Key? key, required this.textProperty, required this.TextAVAlue, required this.MapListAValuePropertyForAll, required this.onselect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Autocomplete<AValuePropertyForAllAppModel>(
      initialValue: TextEditingValue(text: TextAVAlue),
      displayStringForOption: _displayStringForOption,
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text == '') {
          // MainListAValuePropertyForAllAppModel.firstWhere(
          //         (element) =>
          //     element.id ==
          //         ChkSelectItemID(LID, idMainValue))
          return const Iterable<AValuePropertyForAllAppModel>.empty();

          // return MainListAValuePropertyForAllAppModel.where((AValuePropertyForAllAppModel option) {
          //   return option.id
          //       .toString()
          //       .contains(idMainValue);
          // });
        }
        return MapListAValuePropertyForAll[textProperty]!.where(
                (AValuePropertyForAllAppModel option) {
              return option.AValueDescpAr.toString()
                  .contains(textEditingValue.text.toLowerCase());
            });
      },
      onSelected:
          (AValuePropertyForAllAppModel selection) {
            onselect(selection,textProperty);
        // debugPrint('You just selected ${_displayStringForOption(selection)}');
        //
        // myVehicleModelFormData.setDynVal(textProperty, selection.id.toString().trim());
        // print(myVehicleModelFormData.getDynVal(textProperty));
        //
        //
        // // lSubLinkModel[Index].IdMainValue = selection!.id.toString();
        // // lSubLinkModel[Index].MainValue = selection!.AValueDescpAr.toString();
        // // lSubLinkModel[Index].IdMainSubLink = selection!.id.toString() +  lSubLinkModel[Index].IdSubValue.toString();
        // // lSubLinkModel[Index].AddEditMode =
        // // lSubLinkModel[Index].AddEditMode == 1 ? 1 : 2;
        // Navigator.pop(context);
        // setState(() {});
      },
    );
  }






  static String _displayStringForOption(AValuePropertyForAllAppModel option) =>option.AValueDescpAr.toString();



  // Widget buildMainAutoCompulete(String? IdAValue,String textProperty ) {
  //   //myVehicleModelFormData.MakeBrand != null? MapListAValuePropertyForAll['MakeBrand']!.firstWhere((element) => element.id.toString().trim()==myVehicleModelFormData.MakeBrand.toString().trim()).AValueDescpAr.toString() :
  //   String TextAVAlue= '';
  //
  // }


}
