import 'package:flutter/material.dart';
//
// class ExpandableText extends StatefulWidget {
//   final String text;
//
//   ExpandableText({required this.text});
//
//   @override
//   _ExpandableTextState createState() => _ExpandableTextState();
// }
//
// class _ExpandableTextState extends State<ExpandableText> {
//   bool _isExpanded = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           _isExpanded = !_isExpanded; // Toggle expansion on tap
//         });
//       },
//       child: Text(
//         widget.text,
//         maxLines: _isExpanded ? null : 2, // Show full text if expanded, else limit to 2 lines
//         overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
//         style: TextStyle(fontSize: 12),
//
//       ),
//     );
//   }
// }

class ExpandableText extends StatefulWidget {
  final String text;
  final bool isExpanded; // Default to false
  final Color color; // Default to black
  final double fontSize; // Default to 12
  final TextDirection textDirection;
  final int numberLine;
  final FontWeight fontWeight;
  ExpandableText(
      {required this.text,
      this.isExpanded = false,
      this.color = Colors.black,
      this.fontSize = 14,
      this.textDirection = TextDirection.rtl,
      this.numberLine = 2,
      this.fontWeight = FontWeight.normal});

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded; // Initialize with the provided value
  }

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
        maxLines: _isExpanded
            ? null
            : widget
                .numberLine, // Show full text if expanded, else limit to 2 lines
        overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        textDirection: widget.textDirection,
        style: TextStyle(
            fontSize: widget.fontSize,
            color: widget.color,
            fontWeight: widget.fontWeight),
      ),
    );
  }
}
