
import 'package:flutter/material.dart';
import 'AnimationAskJuha.dart';
class AskJuhaButton extends StatefulWidget {
  final VoidCallback onTap;
  const AskJuhaButton({Key? key, required this.onTap}) : super(key: key);

  @override
  State<AskJuhaButton> createState() => _AskJuhaButtonState();
}

class _AskJuhaButtonState extends State<AskJuhaButton> {
  @override
  Widget build(BuildContext context) {
    return    Material(
      color: Colors.transparent,
      child: InkWell(
          splashColor: Colors.red,
          // highlightColor: Colors.blue,
          borderRadius: BorderRadius.all(Radius.circular(20)),
          child:AnimationAskJuha() ,
          onTap: () async {
            widget.onTap();
            // if (  await Vibration.hasVibrator()!=null   ) {
            //   Vibration.vibrate(pattern: [500, 1000, 500, 2000], intensities: [1, 255]);
            // }
            // Vibration.vibrate(duration: 200, amplitude: 32);
          }
      ),
    );
  }
}


