import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
class AboutAskJuha extends StatelessWidget {
  const AboutAskJuha({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          height: 42,
        ),
        Image.asset(
          ImageLinksConstant.thoughtFulManIcon,
          height: 200,
        ),


      ],
    );
  }
}
