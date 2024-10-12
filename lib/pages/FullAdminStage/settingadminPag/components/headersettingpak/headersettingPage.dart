import 'package:juhacar/constants.dart';
import 'package:flutter/material.dart';

import '../mainActionPak/mainActoinPage.dart';


class HeaderSettingPage extends StatelessWidget {
  HeaderSettingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;
    return Column(
      children: [
        Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          // MainUploadStageGCES(),
          //MainInfoViewEditPage(),
          MainActionPage(),
          // Expanded(child: MainInfoViewEditPage())
        ]),
      ],
    );
  }
}

class HeaderSettingGridView extends StatelessWidget {
  const HeaderSettingGridView(
      {Key? key,
      this.crossAxisCount = 3,
      this.childAspectRatio = 1,
      required this.liWid})
      : super(key: key);

  final int crossAxisCount;
  final double childAspectRatio;
  final List<Widget> liWid;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 2,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: defaultPadding,
        mainAxisSpacing: defaultPadding,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) => index == 0 ? liWid[0] : liWid[1],
    );
  }
}
