import 'dart:typed_data';

class DroppedFile {
final String url;
final String name;
final String mime;
final int bytes;
int? acceptedsize=1;
final Uint8List? data;

 DroppedFile({
  required this.url,
  required this.name,
  required this.mime,
  required this.bytes,
  required this.data,
  this.acceptedsize

});

String get size {
  final kb = this.bytes / 1024;
  final mb = kb/1024;

  return mb>1
      ? '${mb.toStringAsFixed(2)} MB'
      : '${kb.toStringAsFixed(2)} KB';



}


}