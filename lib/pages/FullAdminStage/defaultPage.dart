
import 'package:flutter/material.dart';
class defaultPAgeForView extends StatelessWidget {
  const defaultPAgeForView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
          Container(
            height: 800,
            child: Center(
              child:
              SizedBox(
                height: 240,
                width: 240,
                child: Image.asset('assets/cbi.png',fit: BoxFit.fill,),
              ),
            ),
          );
  }
}
