import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, String text) {
  print('p000$text');
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
        duration:Duration(milliseconds: 500)

    ),
  );
}

Future<List<File>> pickImages() async {
  List<File> images = [];
  try {
    var files = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      onFileLoading: (FilePickerStatus status) {
        print(status);
      },
    );
    if (files != null && files.files.isNotEmpty) {
      for (int i = 0; i < files.files.length; i++) {
        images.add(File(files.files[i].path!));
      }
    }
  } catch (e) {
    print(e.toString());
  }
  return images;
}
