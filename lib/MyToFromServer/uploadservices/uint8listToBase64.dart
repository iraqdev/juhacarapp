import 'dart:convert';
import 'dart:typed_data';

String uint8ListTob64(Uint8List uint8list) {
  String base64String = base64Encode(uint8list);
 // String header = "data:image/png;base64,";
 //  return header + base64String;
  return base64String;
}