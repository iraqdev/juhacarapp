import 'package:flutter/material.dart';

class ExpandableText extends StatefulWidget {
  final String text;

  ExpandableText({required this.text});

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded; // Toggle expansion on tap
        });
      },
      child: Text(
        widget.text,
        maxLines: _isExpanded ? null : 2, // Show full text if expanded, else limit to 2 lines
        overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12),
      ),
    );
  }
}
