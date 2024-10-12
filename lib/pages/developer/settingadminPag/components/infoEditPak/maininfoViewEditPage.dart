
import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

class MainInfoViewEditPage extends StatefulWidget {
  const MainInfoViewEditPage({Key? key}) : super(key: key);

  @override
  _MainInfoViewEditPageState createState() => _MainInfoViewEditPageState();
}

class _MainInfoViewEditPageState extends State<MainInfoViewEditPage> with TickerProviderStateMixin {



  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    print(_size.width.toString());
    return
      Container(
          height: _size.width<630? 650: 400,
      width: 600,
      margin: EdgeInsets.only(top: defaultPadding),
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
        borderRadius: const BorderRadius.all(
          Radius.circular(defaultPadding),
        ),
      ),
      child:
      _size.width<630?
      Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children:const [
            // stageViewInfo(),
            // const Divider(
            //   color: Colors.grey,
            //   thickness: 1,
            //   // indent: 20,
            //   // endIndent: 0,
            //   // height: 20,
            // ),
            // QRcodePersonalInfo()
          ]

      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children:const [
          // stageViewInfo(),
          const VerticalDivider(
            color: Colors.grey,
            thickness: 1,
            indent: 20,
            endIndent: 0,
            width: 20,
          ),
          // QRcodePersonalInfo()
        ],
      )




    );

      // Consumer<ViewEditBasicInfopersonal>(
      //   builder: (context, cart, child) {
      //     return
      //
      //         FadeIndexedStack(
      //           index: cart.viewEditBasicInfoPersonalFlage,
      //           children: [
      //             stageViewInfo(),
      //             stageViewInfo(),
      //             stageViewInfo(),
      //             stageViewInfo(),
      //             stageViewInfo(),
      //             stageViewInfo(),
      //           ],
      //         );
      //
      //
      //   },
      // );

  }



}
