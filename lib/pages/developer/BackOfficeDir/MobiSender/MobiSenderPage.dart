import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:http/http.dart' as http;
import 'package:juhacar/constants/error_handling.dart';
import 'dart:convert';

import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class MobiSenderpage extends StatefulWidget {
  const MobiSenderpage({super.key});

  @override
  State<MobiSenderpage> createState() => _MobiSenderpageState();
}

class _MobiSenderpageState extends State<MobiSenderpage> {
  List<List<dynamic>> _csvData = [];
  bool _isUploading = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
  } // Function to pick and parse CSV file
  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      String fileContent = await file.readAsString();
      List<List<dynamic>> csvTable = const CsvToListConverter().convert(fileContent);

      setState(() {
        _csvData = csvTable;
      });
    }
  }

  // Function to send WhatsApp messages via Node.js backend
  Future<void> _sendMessages() async {
    if (_csvData.isEmpty) {
      print('Empty');
      return;
    }

    setState(() {
      _isUploading = true;
    });
    print('begin');
    print(_csvData);
    for (var row in _csvData) {
      try{
        print(row);
        String name = row[0];
        String number = row[1].toString();

        String message = "Hello $name, JuhaCar app is coming soon!";

        print(message);


        String colData = jsonEncode({'mob':number,'msg':message});
        http.Response res = await http.post(
          Uri.parse(MobiSender),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'x-auth-token': myUsersApp_Provider.userApp.token.toString(),
          },
          body: colData,
        );


        print(res.body);
        httpErrorHandle(
          response: res,
          context: context,
          onSuccess: () {
            // if(showmsg==1)
            //   showSnackBar(context, 'Doc Added Successfully!');

          },
        );

      }catch(exp){
        print('${exp.toString()}');
      }

    }

    setState(() {
      _isUploading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return   Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: _pickFile,
            child: Text("Pick CSV File"),
          ),
          const SizedBox(height: 20),
          if (_csvData.isNotEmpty) ...[
            Text("Loaded ${_csvData.length} contacts"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isUploading ? null : _sendMessages,
              child: _isUploading ? CircularProgressIndicator() : Text("Send Messages"),
            ),
          ]
        ],
      ),
    );
  }
}
