//
//
//
import 'package:flutter/material.dart';
import 'dart:math' as math;

class StreetEffectPage extends StatefulWidget {
  final BoxConstraints constraints;
  final double scaleFactor;

  const StreetEffectPage(this.constraints, this.scaleFactor, {Key? key}) : super(key: key);

  @override
  State<StreetEffectPage> createState() => _StreetEffectPageState();
}

class _StreetEffectPageState extends State<StreetEffectPage>
    with SingleTickerProviderStateMixin {
  final Duration duration = const Duration(milliseconds: 3000);
  late Animation<double> _animation;
  late AnimationController _controller;

  double hp = 10;
  int numberSpreate = 10;
  double lineHeight = 0;
  List<double> lh = [];
  List<double> ll = [];
  List<Widget> listPos() {
    List<Widget> lw = [];

    double availableHeight = widget.constraints.maxHeight - 2 * hp;
    double lineHeight = 60 * widget.scaleFactor;
    double totalSpacing = availableHeight - (numberSpreate * lineHeight);
    double spacingBetweenLines = totalSpacing / (numberSpreate - 1);

    for (int i = 0; i < numberSpreate; i++) {
      // Adjust initial top position to start slightly off-screen at the top
      lh.add((i * (lineHeight + spacingBetweenLines)) - lineHeight);

      ll.add((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor);

      lw.add(Positioned(
        left: ll[i],
        top: lh[i],
        child: Container(
          width: 10 * widget.scaleFactor,
          height: lineHeight,
          color: Colors.amber.withOpacity(0.5),
        ),
      ));
    }

    return lw;
  }
  late Animation<double> _spotlightAnimation;

  Widget spotlightEffect() {
    double spotlightSize = 250 * widget.scaleFactor; // Adjust spotlight size as needed

    return Positioned(
      left: ((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor)-(spotlightSize/2),//((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor)*-1, // Same left position as the lines
      top: _spotlightAnimation.value,
      child: Container(
        width: spotlightSize*2,
        height: spotlightSize*2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [Colors.amberAccent.withOpacity(0.3), Colors.transparent], // Adjust colors and opacity as needed
          ),
        ),
      ),
    );
  }
  bool isNight = false;

  @override
  void initState() {
    super.initState();
    DateTime now = DateTime.now();
    isNight = (now.hour >= 19 || now.hour < 6);
    _controller = AnimationController(vsync: this, duration: duration);
    _animation =  Tween<double>(begin: 0, end: 2 * math.pi).animate(_controller)
      ..addListener(() {
        for (int i = 0; i < numberSpreate; ++i) {
          lh[i]++;

          // Reset to a position slightly above the top when off-screen
          if (lh[i] > widget.constraints.maxHeight) {
            lh[i] = -lineHeight;
          }
        }

        setState(() {});
      });
// Spotlight animation
    _spotlightAnimation = Tween<double>(begin: -200, end: widget.constraints.maxHeight + 200)
        .animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: widget.constraints.maxWidth,
        height: widget.constraints.maxHeight,
        child: Stack(
          children:
         [
            if  (isNight) ...[
          ...listPos(), // Dashed lines
        spotlightEffect(), // Spotlight animation
        ]else ...[
              ...listPos(), // Dashed lines (rendered when isNight is false)
            ],

              ]
          // listPos(),
        ),
      ),
    );
  }


}





// import 'package:flutter/material.dart';
// import 'dart:math' as math;
//
// class StreetEffectPage extends StatefulWidget {
//   final BoxConstraints constraints;
//   final double scaleFactor;
//
//   const StreetEffectPage(this.constraints, this.scaleFactor, {Key? key}) : super(key: key);
//
//   @override
//   State<StreetEffectPage> createState() => _StreetEffectPageState();
// }
//
// class _StreetEffectPageState extends State<StreetEffectPage>
//     with SingleTickerProviderStateMixin {
//   final Duration duration = const Duration(milliseconds: 3000);
//   late Animation<double> _animation;
//   late AnimationController _controller;
//   double spotlightSize = 250 ;//* widget.scaleFactor;
//   double hp = 10;
//   int numberSpreate = 10;
//   double lineHeight = 0;
//   List<double> lh = [];
//   List<double> ll = [];
//   List<bool> isHighlightedList = List.generate(10, (_) => false); // Initialize all to false
//
//   late Animation<double> _spotlightAnimation;
//
//   bool isNight = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     DateTime now = DateTime.now();
//     isNight = (now.hour >= 19 || now.hour < 6);
//
//     spotlightSize = 250 * widget.scaleFactor;
//     _controller = AnimationController(vsync: this, duration: duration);
//
//     // Initialize lh and ll lists
//     for (int i = 0; i < numberSpreate; i++) {
//       lh.add(0.0);
//       ll.add(0.0);
//     }
//
//     _animation = Tween<double>(begin: 0, end: 2 * math.pi).animate(_controller)
//       ..addListener(() {
//         for (int i = 0; i < numberSpreate; i++) {
//           lh[i]++;
//
//           if (lh[i] > widget.constraints.maxHeight) {
//             lh[i] = -lineHeight;
//           }
//         }
//
//         setState(() {});
//       });
//
//     // Spotlight animation
//     _spotlightAnimation =
//     Tween<double>(begin: -200, end: widget.constraints.maxHeight + 200)
//         .animate(_controller)
//       ..addListener(() {
//         // Update isHighlightedList based on spotlight position
//         for (int i = 0; i < numberSpreate; i++) {
//           bool isHighlighted = (lh[i] > _spotlightAnimation.value - spotlightSize / 2) &&
//               (lh[i] + lineHeight < _spotlightAnimation.value + spotlightSize / 2);
//           isHighlightedList[i] = isHighlighted;
//         }
//
//         setState(() {});
//       });
//
//     _controller.repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     lineHeight = 60 * widget.scaleFactor;
//
//     return Material(
//       color: Colors.transparent,
//       child: Container(
//         width: widget.constraints.maxWidth,
//         height: widget.constraints.maxHeight,
//         child: Stack(
//           children: [
//             if (isNight) ...[
//               ...listPos(), // Dashed lines
//               spotlightEffect(), // Spotlight animation
//             ] else ...[
//               ...listPos(), // Dashed lines (rendered when isNight is false)
//             ],
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> listPos() {
//     List<Widget> lw = [];
//
//     double availableHeight = widget.constraints.maxHeight - 2 * hp;
//     double totalSpacing = availableHeight - (numberSpreate * lineHeight);
//     double spacingBetweenLines = totalSpacing / (numberSpreate - 1);
//
//     for (int i = 0; i < numberSpreate; i++) {
//       lh.add((i * (lineHeight + spacingBetweenLines)) - lineHeight);
//       ll.add((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor);
//
//       lw.add(Positioned(
//         left: ll[i],
//         top: lh[i],
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 300),
//           width: 10 * widget.scaleFactor,
//           height: lineHeight,
//           decoration: BoxDecoration(
//             color: isHighlightedList[i]
//                 ? Colors.amber.withOpacity(0.8)
//                 : Colors.amber.withOpacity(0.5),
//             boxShadow: isHighlightedList[i]
//                 ? [
//               BoxShadow(
//                 color: Colors.yellow.withOpacity(0.5),
//                 spreadRadius: 3,
//                 blurRadius: 5,
//               ),
//             ]
//                 : null,
//           ),
//         ),
//       ));
//     }
//
//     return lw;
//   }
//
//   Widget spotlightEffect() {
//     double spotlightSize = 250 * widget.scaleFactor;
//
//     return Positioned(
//       left: ((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor) -
//           (spotlightSize / 2),
//       top: _spotlightAnimation.value,
//       child: Container(
//         width: spotlightSize * 2,
//         height: spotlightSize * 2,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: RadialGradient(
//             colors: [
//               Colors.amberAccent.withOpacity(0.3),
//               Colors.transparent
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'dart:math' as math;
//
// class StreetEffectPage extends StatefulWidget {
//   final BoxConstraints constraints;
//   final double scaleFactor;
//
//   const StreetEffectPage(this.constraints, this.scaleFactor, {Key? key})
//       : super(key: key);
//
//   @override
//   State<StreetEffectPage> createState() => _StreetEffectPageState();
// }
//
// class _StreetEffectPageState extends State<StreetEffectPage>
//     with SingleTickerProviderStateMixin {
//   final Duration duration = const Duration(milliseconds: 3000);
//   late Animation<double> _animation;
//   late AnimationController _controller;
//
//   double hp = 10;
//   int numberSpreate = 10;
//   double lineHeight = 0;
//   List<double> lh = [];
//   List<double> ll = [];
//   // List<bool> isHighlightedList = List.generate(10, (_) => false); // Initialize all to false
//   List<bool> isHighlightedList = [];
//   late Animation<double> _spotlightAnimation;
//
//   bool isNight = false;
//   double spotlightSize = 250 ;
//   @override
//   void initState() {
//     super.initState();
//
//     DateTime now = DateTime.now();
//     isNight = (now.hour >= 19 || now.hour < 6); // Adjust as needed
//     spotlightSize = 250* widget.scaleFactor;
//     _controller = AnimationController(vsync: this, duration: duration);
//
//     // Initialize lh and ll lists here in initState
//     for (int i = 0; i < numberSpreate; i++) {
//       lh.add(0.0);
//       ll.add(0.0);
//     }
//
//     _animation = Tween<double>(begin: 0, end: 2 * math.pi).animate(_controller)
//       ..addListener(() {
//         for (int i = 0; i < numberSpreate; ++i) {
//           lh[i]++;
//
//           if (lh[i] > widget.constraints.maxHeight) {
//             lh[i] = -lineHeight;
//           }
//         }
//
//         setState(() {});
//       });
//
//     // Spotlight animation
//     _spotlightAnimation =
//     Tween<double>(begin: -200, end: widget.constraints.maxHeight + 200)
//         .animate(_controller)
//       ..addListener(() {
//         // Update isHighlightedList based on spotlight position
//         for (int i = 0; i < numberSpreate; i++) {
//           bool isHighlighted = (lh[i] > _spotlightAnimation.value - spotlightSize / 2) &&
//               (lh[i] + lineHeight < _spotlightAnimation.value + spotlightSize / 2);
//           isHighlightedList[i] = isHighlighted;
//         }
//
//         setState(() {});
//       });
//
//     _controller.repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Initialize lineHeight here, after scaleFactor is calculated
//     lineHeight = 60 * widget.scaleFactor;
//
//     // Adjust numberSpreate based on screen height
//     numberSpreate = (widget.constraints.maxHeight / (60 * widget.scaleFactor)).ceil();
//     isHighlightedList = List.generate(numberSpreate, (_) => false);
//
//     return Material(
//       color: Colors.transparent,
//       child: Container(
//         width: widget.constraints.maxWidth,
//         height: widget.constraints.maxHeight,
//         child: Stack(
//           children: [
//             if (isNight) ...[
//               ...listPos(), // Dashed lines
//               spotlightEffect(), // Spotlight animation
//             ] else ...[
//               ...listPos(), // Dashed lines (rendered when isNight is false)
//             ],
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> listPos() {
//     List<Widget> lw = [];
//
//     double availableHeight = widget.constraints.maxHeight - 2 * hp;
//     double totalSpacing = availableHeight - (numberSpreate * lineHeight);
//     double spacingBetweenLines = totalSpacing / (numberSpreate - 1);
//
//     for (int i = 0; i < numberSpreate; i++) {
//       lh.add((i * (lineHeight + spacingBetweenLines)) - lineHeight);
//       ll.add((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor);
//
//       lw.add(Positioned(
//         left: ll[i],
//         top: lh[i],
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 300),
//           width: 10 * widget.scaleFactor,
//           height: lineHeight,
//           decoration: BoxDecoration(
//             color: isHighlightedList[i]
//                 ? Colors.amber.withOpacity(0.8)
//                 : Colors.amber.withOpacity(0.5),
//             boxShadow: isHighlightedList[i]
//                 ? [
//               BoxShadow(
//                 color: Colors.yellow.withOpacity(0.5),
//                 spreadRadius: 3,
//                 blurRadius: 5,
//               ),
//             ]
//                 : null,
//           ),
//         ),
//       ));
//     }
//
//     return lw;
//   }
//
//   Widget spotlightEffect() {
//     double spotlightSize = 250 * widget.scaleFactor;
//
//     return Positioned(
//       left: ((widget.constraints.maxWidth / 10 + 5) * widget.scaleFactor) -
//           (spotlightSize / 2),
//       top: _spotlightAnimation.value,
//       child: Container(
//         width: spotlightSize * 2,
//         height: spotlightSize * 2,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: RadialGradient(
//             colors: [
//               Colors.amberAccent.withOpacity(0.3),
//               Colors.transparent
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }