import 'package:flutter/material.dart';

class MyActionButton extends StatefulWidget {
  final String label;
  final Color selectedColor;
  final Function() onPressed;
  final ValueNotifier<String>
      selectedActionNotifier; // Use a ValueNotifier to share the selected action

  MyActionButton({
    required this.label,
    required this.selectedColor,
    required this.onPressed,
    required this.selectedActionNotifier,
  });

  @override
  _MyActionButtonState createState() => _MyActionButtonState();
}

class _MyActionButtonState extends State<MyActionButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        widget.selectedActionNotifier.value = widget.label.toLowerCase();
        widget.onPressed();
      },
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            // Changed to WidgetState
            if (states.contains(WidgetState.pressed)) {
              return widget.selectedColor;
            } else if (widget.selectedActionNotifier.value ==
                widget.label.toLowerCase()) {
              return widget.selectedColor;
            }
            return null;
          },
        ),
        foregroundColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.pressed) &&
                widget.selectedActionNotifier.value != 'pending') {
              return Colors.white; // White when pressed, except for 'pending'
            } else if (widget.selectedActionNotifier.value ==
                    widget.label.toLowerCase() &&
                widget.selectedActionNotifier.value != 'pending') {
              return Colors.white; // White when selected, except for 'pending'
            }
            return Colors.black;
          },
        ),
        textStyle: WidgetStateProperty.all<TextStyle>(
          TextStyle(
            fontWeight: widget.selectedActionNotifier.value ==
                    widget.label.toLowerCase()
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ),
      child: Text(widget.label),
    );
  }
}
// class _MyActionButtonState extends State<MyActionButton> {
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {
//         widget.selectedActionNotifier.value = widget.label.toLowerCase();
//         widget.onPressed();
//       },
//       style: ButtonStyle(
//         backgroundColor: WidgetStateProperty.resolveWith<Color?>( // Changed to WidgetStateProperty
//               (Set<MaterialState> states) {
//             if (states.contains(MaterialState.pressed)) {
//               return widget.selectedColor;
//             } else if (widget.selectedActionNotifier.value == widget.label.toLowerCase()) {
//               return widget.selectedColor;
//             }
//             return null;
//           },
//         ),
//         foregroundColor: WidgetStateProperty.resolveWith<Color?>( // Changed to WidgetStateProperty
//               (Set<MaterialState> states) {
//             if (states.contains(MaterialState.pressed) ||
//                 widget.selectedActionNotifier.value == widget.label.toLowerCase()) {
//               return Colors.white;
//             }
//             return Colors.black;
//           },
//         ),
//         textStyle: WidgetStateProperty.all<TextStyle>( // Replace MaterialStateProperty with WidgetStateProperty
//           TextStyle(
//             color: widget.selectedActionNotifier.value == widget.label.toLowerCase() ? Colors.white : Colors.black,
//             fontWeight: widget.selectedActionNotifier.value == widget.label.toLowerCase() ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ),
//       child: Text(widget.label),
//     );
//   }
// }

// class _MyActionButtonState extends State<MyActionButton> {
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: () {
//         widget.selectedActionNotifier.value = widget.label.toLowerCase();
//         widget.onPressed();
//       },
//       style: ButtonStyle(
//         backgroundColor: MaterialStateProperty.resolveWith<Color?>(
//               (Set<MaterialState> states) {
//             if (states.contains(MaterialState.pressed))
//             {
//             return widget.selectedColor;
//
//             } else if (widget.selectedActionNotifier.value == widget.label.toLowerCase()) {
//             return widget.selectedColor;
//             }
//             return null;
//           },
//         ),
//         foregroundColor: MaterialStateProperty.resolveWith<Color?>(
//               (Set<MaterialState> states) {
//             if (states.contains(MaterialState.pressed)
//             ||
//             widget.selectedActionNotifier.value == widget.label.toLowerCase()) {
//             return Colors.white; // Always white when pressed or selected
//             }
//             return Colors.black;
//           },
//         ),
//         textStyle: MaterialStateProperty.all<TextStyle>(
//           TextStyle(
//             fontWeight: widget.selectedActionNotifier.value == widget.label.toLowerCase() ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ),
//       child: Text(widget.label),
//     );
//   }
// }
