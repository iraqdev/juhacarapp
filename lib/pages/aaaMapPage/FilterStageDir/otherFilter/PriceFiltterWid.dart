import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:provider/provider.dart'; // Assuming you are using Provider

class BottomSheetPriceContent extends StatefulWidget {
  final Function(BuildContext)
      onSubmitSearch; // Receive the function from the parent

  BottomSheetPriceContent({required this.onSubmitSearch});

  @override
  _BottomSheetPriceContentState createState() =>
      _BottomSheetPriceContentState();
}

class _BottomSheetPriceContentState extends State<BottomSheetPriceContent> {
  final _formKey = GlobalKey<FormState>();
  String _currency = 'Dollar';
  String _privacy = 'Public';
  String _price = '';
  final FocusNode _priceFocusNode = FocusNode();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      FilterProvider filterProvider =
          Provider.of<FilterProvider>(context, listen: false);

      // Create the search expression for price, currency, and privacy filtering
      List<SearchDynModel> textExpr = [];
      List<DeclareBasicField> listDeclareBasicField = [];
      // listDeclareBasicField = filterProvider.listDeclareBasicField.toList();
      // Add price filter if privacy is public
      if (_privacy == 'Public') {
        SearchDynModel priceFilter = addToTextExpr(
          nameF: CoreMainModel.PriceValFN(),
          typeF: 'number', // Assuming it's a number
          haveRange: false,
          opr1: '=',
          valueF1: _price,
          opr2: '',
          valueF2: '',
        );
        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.PriceValFN());
        textExpr.add(priceFilter);
        listDeclareBasicField.add(new DeclareBasicField(
            typeProperty: CoreMainModel.PriceValFN(),
            idProperty: _price.toString(),
            titleProperty: '${_price.toLowerCase()}'));

        // Add currency filter
        SearchDynModel currencyFilter = addToTextExpr(
          nameF: CoreMainModel.currencyTypeFN(), // Assuming this field exists
          typeF: 'string',
          haveRange: false,
          opr1: '=',
          valueF1: _currency.toLowerCase(), // 'dollar' or 'dinar'
          opr2: '',
          valueF2: '',
        );
        textExpr.removeWhere(
            (element) => element.nameF == CoreMainModel.currencyTypeFN());
        textExpr.add(currencyFilter);

        listDeclareBasicField.add(new DeclareBasicField(
            typeProperty: CoreMainModel.currencyTypeFN(),
            idProperty: _currency.toLowerCase().toString(),
            titleProperty: '${_currency.toLowerCase()}'));
      }

      // Add privacy filter
      SearchDynModel privacyFilter = addToTextExpr(
        nameF: CoreMainModel.ShowPriceFN(),
        typeF: 'string',
        haveRange: false,
        opr1: '=',
        valueF1: _privacy.toLowerCase(), // 'public' or 'private'
        opr2: '',
        valueF2: '',
      );
      textExpr.removeWhere(
          (element) => element.nameF == CoreMainModel.ShowPriceFN());
      textExpr.add(privacyFilter);
      listDeclareBasicField.add(new DeclareBasicField(
          typeProperty: CoreMainModel.ShowPriceFN(),
          idProperty: _privacy.toLowerCase().toString(),
          titleProperty: _privacy.toLowerCase().toString() == 'private'
              ? 'السعر خاص'
              : 'السعر عام',
          Lock: false,
          indexProperty: 0));
      // listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.DepartmentIdFN(),idProperty: department,titleProperty: departmentAr,Lock:false,indexProperty:0));

      // Update the filters in the FilterProvider
      filterProvider.setOtherExpr(
          0, textExpr, listDeclareBasicField); //listDeclareBasicField

      // Call the search function passed from the parent
      widget.onSubmitSearch(context);

      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _priceFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16.0,
        right: 16.0,
        top: 16.0,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            TextFormField(
              focusNode: _priceFocusNode,
              decoration: InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(FocusNode());
              },
              validator: (value) {
                if (_privacy == 'Public' && (value == null || value.isEmpty)) {
                  return 'Please enter a price';
                }
                return null;
              },
              onSaved: (value) {
                _price = value!;
              },
            ),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: 'Currency'),
              initialValue: _currency,
              onChanged: (newValue) {
                setState(() {
                  _currency = newValue!;
                });
              },
              items: <String>['Dollar', 'Dinar']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: 'Privacy'),
              initialValue: _privacy,
              onChanged: (newValue) {
                setState(() {
                  _privacy = newValue!;
                });
              },
              items: <String>['Public', 'Private']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
