import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('About JuhaCar'),
        elevation: 0,
      ),
      body: Container(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/juhacarimg/icon128.png',
              width: 100,
              height: 100,
            ),
            SizedBox(height: 16.0),
            Text(
              'JuhaCar',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'Version 1.0',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 16.0),
            Text(
              'JuhaCar is your first platform provide completely service for your car from one point.' 'Discover the all service and spare parte near from you, ',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
