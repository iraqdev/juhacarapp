import 'package:flutter/material.dart';

class StatisticsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true, // Center the title
        title: Text(
          'احصائيات',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
          icon: Icon(Icons.arrow_forward_rounded, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop(); // Pop to the previous page
          },
        )],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'لاتوجد احصائيات حالياً',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Center(
              // Placeholder for chart
              child: Icon(
                Icons.bar_chart,
                size: 100,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
