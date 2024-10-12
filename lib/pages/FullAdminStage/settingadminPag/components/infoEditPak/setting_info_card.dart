import 'package:juhacar/provider/ViewEditBasicInfopersonal.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../../constants.dart';


class SettingInfoCard extends StatelessWidget {
  const SettingInfoCard({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.iconsettingData,
    required this.amountOfFiles,
    required this.indexInfo,
  }) : super(key: key);

  final String title, svgSrc, amountOfFiles;
  final IconData iconsettingData;
  final int indexInfo;

  @override
  Widget build(BuildContext context) {
       final providerViewEditBasicInfopersonal =   Provider.of<ViewEditBasicInfopersonal>(context, listen: false);
    return
      Container(
      margin: EdgeInsets.only(top: defaultPadding),
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: primaryColor.withOpacity(0.15)),
        borderRadius: const BorderRadius.all(
          Radius.circular(defaultPadding),
        ),
      ),
      child:
      Row(
        children: [
          SizedBox(
            height: 20,
            width: 20,
            child: kIsWeb==true?Icon(iconsettingData) : SvgPicture.asset(svgSrc),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "$indexInfo Files",
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          IconButton(icon: Icon(Icons.edit),onPressed: ( ){
            providerViewEditBasicInfopersonal.setviewEditBasicInfoPersonalFlage(indexInfo);
          },)
        ],
      ),
    );
  }
}
