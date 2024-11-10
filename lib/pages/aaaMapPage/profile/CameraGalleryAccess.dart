import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraGalleryAccess extends StatefulWidget {
  @override
  _CameraGalleryAccessState createState() => _CameraGalleryAccessState();
}

class _CameraGalleryAccessState extends State<CameraGalleryAccess> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  // Method to check and request permissions
  Future<void> _requestPermissions() async {
    await Permission.camera.request();
    await Permission.photos.request();
  }

  // Method to pick an image from the gallery
  Future<void> _pickImageFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // Method to capture an image from the camera
  Future<void> _captureImageFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _requestPermissions(); // Request permissions on init
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Access Camera & Gallery'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _image == null
                ? Text('No image selected.')
                : Image.file(
              _image!,
              height: 300,
              width: 300,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickImageFromGallery,
              child: Text('Select Image from Gallery'),
            ),
            ElevatedButton(
              onPressed: _captureImageFromCamera,
              child: Text('Capture Image from Camera'),
            ),
          ],
        ),
      ),
    );
  }
}
