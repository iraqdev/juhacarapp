// import 'package:flutter/material.dart';
//
// class CustomSwitch extends StatefulWidget {
//   final bool value;
//   final ValueChanged<bool> onChanged;
//
//   CustomSwitch({required this.value, required this.onChanged});
//
//   @override
//   _CustomSwitchState createState() => _CustomSwitchState();
// }
//
// class _CustomSwitchState extends State<CustomSwitch> {
//   bool isOn = false;
//
//   @override
//   void initState() {
//     super.initState();
//     isOn = widget.value;
//   }
//
//   void toggleSwitch() {
//     setState(() {
//       isOn = !isOn;
//       widget.onChanged(isOn);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: toggleSwitch,
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 200),
//         width: 60.0,
//         height: 35.0,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20.0),
//           color: isOn ? Colors.blue : Colors.grey[300],
//         ),
//         child: Stack(
//           children: <Widget>[
//             AnimatedPositioned(
//               duration: Duration(milliseconds: 200),
//               curve: Curves.easeIn,
//               top: 3.0,
//               left: isOn ? 25.0 : 3.0,
//               right: isOn ? 3.0 : 25.0,
//               child: AnimatedContainer(
//                 duration: Duration(milliseconds: 200),
//                 width: 28.0,
//                 height: 28.0,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: isOn ? Colors.white : Colors.grey[600],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }