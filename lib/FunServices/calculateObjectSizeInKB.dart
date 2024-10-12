import 'dart:convert';
import 'dart:typed_data';

double calculateObjectSizeInKB(dynamic object) {
  // Convert the object to a JSON string
  String jsonString = jsonEncode(object);

  // Convert the JSON string to bytes
  Uint8List bytes = Uint8List.fromList(utf8.encode(jsonString));

  // Calculate the size in KB (1 KB = 1024 bytes)
  double sizeInKB = bytes.lengthInBytes / 1024;

  return sizeInKB;
}