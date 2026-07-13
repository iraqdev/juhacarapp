import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:juhacar/constants/utils.dart';

class MobiSenderpage extends StatefulWidget {
  const MobiSenderpage({super.key});

  @override
  State<MobiSenderpage> createState() => _MobiSenderpageState();
}

class _MobiSenderpageState extends State<MobiSenderpage> {
  List<List<dynamic>> _csvData = [];
  bool _isUploading = false;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      String fileContent = await file.readAsString();
      List<List<dynamic>> csvTable =
          const CsvToListConverter().convert(fileContent);

      setState(() {
        _csvData = csvTable;
      });
    }
  }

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
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    for (var row in _csvData) {
      try {
        print(row);
        String name = row[0].toString();
        String number = row[1].toString();

        String message = "Hello $name, JuhaCar app is coming soon!";

        print(message);

        await _firestore.collection('sms_requests').add({
          'phone': number,
          'message': message,
          'source': 'mobi_sender_csv',
          'requestedByUid': uid,
          'createdAt': DateTime.now().toIso8601String(),
        });
      } catch (exp) {
        print(exp.toString());
        if (mounted) {
          showSnackBar(context, exp.toString());
        }
      }
    }

    if (mounted) {
      showSnackBar(context, 'تمت إضافة طلبات الإرسال إلى قائمة المعالجة.');
    }

    setState(() {
      _isUploading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
              child: _isUploading
                  ? CircularProgressIndicator()
                  : Text("Send Messages"),
            ),
          ]
        ],
      ),
    );
  }
}
