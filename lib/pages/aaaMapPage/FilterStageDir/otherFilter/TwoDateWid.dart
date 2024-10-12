import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:provider/provider.dart'; // Assuming you are using Provider// Assuming you are using Provider for the filter logic

class Twodatewid extends StatefulWidget {
  final Function(BuildContext) onSubmitSearch; // Receive the function from the parent

  Twodatewid({required this.onSubmitSearch});

  @override
  _TwodatewidState createState() => _TwodatewidState();
}

class _TwodatewidState extends State<Twodatewid> {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      width: 400,
      height: 400,
      child: Column(
        children: <Widget>[
          Text(
            'Select Start Date',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.0),
          ElevatedButton(
            child: Text('Pick Start Date'),
            onPressed: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _startDate,
                firstDate: DateTime(2000),
                lastDate: DateTime(2101),
              );
              if (picked != null) {
                setState(() {
                  _startDate = picked;
                });
                print(_startDate);
              }
            },
          ),
          SizedBox(height: 8.0),
          Text(
            'Selected Start Date: ${_startDate.toLocal().toString().split(' ')[0]}',
            style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
          ),
          SizedBox(height: 16.0),
          Text(
            'Select End Date',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16.0),
          ElevatedButton(
            child: Text('Pick End Date'),
            onPressed: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _endDate,
                firstDate: DateTime(2000),
                lastDate: DateTime(2101),
              );
              if (picked != null) {
                setState(() {
                  _endDate = picked;
                });
              }
            },
          ),
          SizedBox(height: 8.0),
          Text(
            'Selected End Date: ${_endDate.toLocal().toString().split(' ')[0]}',
            style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
          ),
          SizedBox(height: 32.0),
          ElevatedButton(
            child: Text('Done'),
            onPressed: () {


              // Convert dates to ISO8601 String format
              String startIsoDate = _startDate.toLocal().toString().split(' ')[0];//.toIso8601String();
              String endIsoDate = _endDate.toLocal().toString().split(' ')[0];//.toIso8601String();

              // Call the search function with selected dates
              _applyDateSearch(context, startIsoDate, endIsoDate);
            },
          ),
        ],
      ),
    );
  }

  // Function to apply date-based search
  void _applyDateSearch(BuildContext context, String startIsoDate, String endIsoDate) {
    FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);

    // Create the search expression for the date range
    List<SearchDynModel> textExpr = [];

    SearchDynModel dateFilter = addToTextExpr(
      nameF: CoreMainModel.DateCreatedFN(), // Assuming this is the field for date
      typeF: 'date',
      haveRange: true,
      opr1: '>=',
      valueF1: startIsoDate,
      opr2: '<=',
      valueF2: endIsoDate,
    );

    textExpr.removeWhere((element) => element.nameF == CoreMainModel.DateCreatedFN());
    textExpr.add(dateFilter);

    List<DeclareBasicField> listDeclareBasicField =[];
    listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.DateCreatedFN(),idProperty: startIsoDate.toString(),titleProperty: startIsoDate.toString() + '${endIsoDate.toString().toString().isEmpty?'':' - ${endIsoDate.toString()}'}',Lock:false,indexProperty:0 ));
    // Update the filters in the FilterProvider
    filterProvider.setOtherExpr(0, textExpr, listDeclareBasicField);

    // Call the search function passed from the parent
    widget.onSubmitSearch(context);
    Navigator.pop(context);
    // Navigator.pop(context);
  }
}
