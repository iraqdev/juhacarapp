// import 'package:flutter/material.dart';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// class LogPage extends StatefulWidget {
//   @override
//   _LogPageState createState() => _LogPageState();
// }
//
// class _LogPageState extends State<LogPage> {
//   Future<String>? _logContent;
//
//   @override
//   void initState() {
//     super.initState();
//     _logContent = readLogFile(); // Start reading the log file
//   }
//
//   // Function to read the log file
//   Future<String> readLogFile() async {
//     try {
//       final directory = await getApplicationDocumentsDirectory();
//       final file = File('${directory.path}/log.txt');
//       if (await file.exists()) {
//         String contents = await file.readAsString();
//         return contents;
//       } else {
//         return 'Log file not found.';
//       }
//     } catch (e) {
//       return 'Error reading log file: $e';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Log File")),
//       body: FutureBuilder<String>(
//         future: _logContent,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator()); // Show loading while reading the file
//           } else if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text('No log data found.'));
//           } else {
//             return SingleChildScrollView(
//               padding: EdgeInsets.all(16.0),
//               child: Text(snapshot.data!, style: TextStyle(fontSize: 16.0)),
//             ); // Display the log content inside a scrollable view
//           }
//         },
//       ),
//     );
//   }
// }