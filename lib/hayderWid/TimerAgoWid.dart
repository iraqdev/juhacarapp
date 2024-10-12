import 'dart:async';

import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

class TimeAgoWidget extends StatefulWidget {
  final DateTime dateTime;

  const TimeAgoWidget({Key? key, required this.dateTime}) : super(key: key);

  @override
  _TimeAgoWidgetState createState() => _TimeAgoWidgetState();
}

class _TimeAgoWidgetState extends State<TimeAgoWidget> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didUpdateWidget(TimeAgoWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dateTime != widget.dateTime) {
      _startTimer(); // Restart the timer if dateTime changes
    }
  }

  void _startTimer() {
    _timer?.cancel(); // Cancel any existing timer

    final difference = DateTime.now().difference(widget.dateTime);
    Duration refreshInterval;

    if (difference.inHours < 1) {
      refreshInterval = const Duration(minutes: 1);
    } else if (difference.inDays < 1) {
      refreshInterval = const Duration(hours: 1);
    } else {
      refreshInterval = const Duration(days: 1);
    }

    _timer = Timer.periodic(refreshInterval, (timer) {
      print('hello');
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    //, clock: DateTime.now()
    return Text(timeago.format(widget.dateTime, locale: 'ar'),
      textDirection: TextDirection.rtl,
      style: TextStyle(fontSize: 12, color: Colors.grey),);
  }
}