import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/calculateObjectSizeInKB.dart';



class ObjectSizeCalculator extends StatefulWidget {
  final dynamic exampleObject;

  const ObjectSizeCalculator({super.key, this.exampleObject});
  @override
  _ObjectSizeCalculatorState createState() => _ObjectSizeCalculatorState();
}

class _ObjectSizeCalculatorState extends State<ObjectSizeCalculator> {



  // Function to show the size in ScaffoldMessenger
  void showSizeInScaffold(BuildContext context) {
    double sizeInKB = calculateObjectSizeInKB(widget.exampleObject);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('The size of the object is: ${sizeInKB.toStringAsFixed(2)} KB'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(child:
    ElevatedButton(
      onPressed: () => showSizeInScaffold(context),
      child: Text('Calculate Object Size'),
    ),
        );
  }
}
