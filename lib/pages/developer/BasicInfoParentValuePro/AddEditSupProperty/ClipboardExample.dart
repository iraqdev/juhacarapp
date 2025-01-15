import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ClipboardExample extends StatefulWidget {
  @override
  _ClipboardExampleState createState() => _ClipboardExampleState();
}

class _ClipboardExampleState extends State<ClipboardExample> {
  List<List<String>>? tableData;

  Future<void> readClipboard() async {
    try {
      final clipboardData = await Clipboard.getData('text/plain');
      if (clipboardData != null && clipboardData.text != null) {
        // Split rows and columns
        print(clipboardData);
        final rows = clipboardData.text!.trim().split('\n');
        final data = rows.map((row) => row.split('\t')).toList();

        setState(() {
          tableData = data; // Store the table data
        });
      }
    } catch (e) {
      print("Error reading clipboard: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clipboard Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: readClipboard,
              child: Text('Read from Clipboard'),
            ),
            SizedBox(height: 20),
            tableData != null
                ? Expanded(
              child: ListView.builder(
                itemCount: tableData!.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(tableData![index].join(' | ')),
                  );
                },
              ),
            )
                : Text('No data from clipboard yet.'),
          ],
        ),
      ),
    );
  }
}
