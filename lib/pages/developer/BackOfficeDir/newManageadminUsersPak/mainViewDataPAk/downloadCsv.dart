// import 'dart:html';
// import 'dart:convert';
//
// // import 'package:flutter/foundation.dart';
// // void downloadCsv(String csvDataG,String fileNAme) {
// //   // Generate the CSV data as a string
// //   String csvData =  csvDataG;//'column1,column2\nvalue1,value2\n';
// //
// //   // Create a blob object from the CSV data
// //   Blob csvBlob = Blob([csvData], 'text/csv');
// //
// //   // Create a URL that points to the blob object
// //   var url = Url.createObjectUrl(csvBlob);
// //
// //   // Create a new anchor element
// //   var Anchor =   AnchorElement()
// //     ..href = url
// //     ..download = '$fileNAme.csv';
// //
// //   // Simulate a click on the link to trigger the download
// //   Anchor.click();
// // }
//
//
// void downloadCsvUTF8( csvDataG,String fileNAme) {
//
//   // Encode the CSV string as a UTF-8 byte array.
//   List<int> csvUtf8 = utf8.encode(csvDataG.toString());
//   // List<int> csvUtf8 = utf8.encode(csvDataG.toString());
//   // Create a blob object from the CSV data
//   Blob csvBlob = Blob([csvUtf8]);
//
//   // Create a URL that can be used to download the CSV file.
//   String csvUrl = Url.createObjectUrl(csvBlob);
//
//   AnchorElement anchorElement =   AnchorElement()
//     ..href = csvUrl
//     ..download = '$fileNAme.csv';
//
//   // Add the <a> element to the document and trigger a click event on it to initiate the download.
//   document.body?.append(anchorElement);
//   anchorElement.click();
// }
//
// //Uri.encodeComponent(text)
//
// // void downloadCsvUni( csvDataG,String fileNAme) {
// //
// //   // Encode the CSV string as a UTF-8 byte array.
// //   List<int> csvUtf8 = utf8.encode(csvDataG.toString());
// //   // List<int> csvUtf8 = utf8.encode(csvDataG.toString());
// //   // Create a blob object from the CSV data
// //   Blob csvBlob = Blob([csvUtf8],'text/csv',"uni");
// //   var href = UriData.fromString(csvDataG, encoding: Unicode);
// //
// //   AnchorElement anchorElement =   AnchorElement()
// //     ..href = href
// //     ..download = 'hh$fileNAme.csv';
// //
// //   // Add the <a> element to the document and trigger a click event on it to initiate the download.
// //   document.body?.append(anchorElement);
// //   anchorElement.click();
// // }