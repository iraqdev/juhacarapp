import 'package:flutter/material.dart';

class CenterNotification extends StatelessWidget {
  final GlobalKey<ScaffoldMessengerState> scaffoldKey;

  CenterNotification({required this.scaffoldKey});

  void showNotification(String message) {
    scaffoldKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(); // You can customize the UI here if needed
  }
}
