
import 'package:flutter/material.dart';
import 'package:juhacar/hayderWid/AnimationHalfAskJuha.dart';
import 'AnimationAskJuha.dart';
class AskJuhaHalfButton extends StatefulWidget {
  final VoidCallback onTap;
  const AskJuhaHalfButton({Key? key, required this.onTap}) : super(key: key);

  @override
  State<AskJuhaHalfButton> createState() => _AskJuhaHalfButtonState();
}

class _AskJuhaHalfButtonState extends State<AskJuhaHalfButton> {
  @override
  Widget build(BuildContext context) {
    return    SizedBox(
      width: MediaQuery.of(context).size.width / 2,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
            splashColor: Colors.red,
            // highlightColor: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            child:AnimationHalfAskJuha() ,
            onTap: () async {
              widget.onTap();
              // if (  await Vibration.hasVibrator()!=null   ) {
              //   Vibration.vibrate(pattern: [500, 1000, 500, 2000], intensities: [1, 255]);
              // }
              // Vibration.vibrate(duration: 200, amplitude: 32);
            }
        ),
      ),
    );
  }
}


