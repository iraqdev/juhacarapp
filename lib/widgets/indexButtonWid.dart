import 'package:flutter/material.dart';
import 'package:juhacar/styles.dart';


class IndexButtonWidget extends StatefulWidget {
  final String imagePath;
  final String TitleButton;
  final bool selectedButton;

  final String localeName;
  const IndexButtonWidget({Key? key,
    required  this.imagePath,
    required this.TitleButton,
    required  this.selectedButton,//green grey white
    required this.localeName
  }) : super(key: key);

  @override
  _IndexButtonWidgetState createState() => _IndexButtonWidgetState();
}

class _IndexButtonWidgetState extends State<IndexButtonWidget> {


    int hoverButton=0;
  @override
  Widget build(BuildContext context) {

    BoxFit bf = BoxFit.contain;
    return

      MouseRegion(
        onEnter: (PointerEvent pe) {
          hoverButton = 1;//(pe, index,providerIndexSystemIndex);
        },
        // onHover: _updateLocation,
        onExit: (PointerEvent pe) {
          hoverButton = 0;//_incrementExit(pe, -1,providerIndexSystemIndex);
        },

        child: Tooltip(
            preferBelow: true,
            verticalOffset: 40,
            textStyle:TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Styles.defaultLightWhiteColor),
            message: widget.TitleButton,
            child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0,vertical: 12),
            child: SizedBox(
            width: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Image.asset('name')

                Container(
                  width: 92,
                  height: 100,
                  decoration:
                  widget.selectedButton == true?
                  BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        widget.imagePath,
                      ),
                      fit: bf,
                    ),
                    borderRadius: Styles.defaultBorderRadius,
                    color: Styles.defaultGreenColor.withOpacity(0.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300.withOpacity(0.8),
                        spreadRadius: 4,
                        blurRadius: 4,
                      )
                    ],
                  )
                      :  hoverButton==1
                      ? BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        widget.imagePath,
                      ),
                      fit: bf,
                    ),
                    color: Styles.defaultGreyColor.withOpacity(0.5),
                    borderRadius: Styles.defaultBorderRadius,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300.withOpacity(0.8),
                        spreadRadius: 4,
                        blurRadius: 4,
                      )
                    ],
                  )
                      :
                  BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        widget.imagePath,
                      ),
                      fit: bf,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  // child:Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: SvgPicture.asset(image),
                  // ),

                ),
                // Padding(
                //   padding: const EdgeInsets.all(   8.0),
                //   child: Text(
                //
                //       widget.TitleButton.toUpperCase(),
                //       // textAlign:      AppLocalizations.of(context)!.localeName=="en"?TextAlign.left: TextAlign.right,
                //       textDirection:widget.localeName=="en"? TextDirection.ltr: TextDirection.rtl,
                //       style: TextStyle(
                //           height: 1.0 ,// the height between text, default is 1.0
                //           // letterSpacing: 1.0,
                //           color: Styles.defaultDarkWhiteColor,fontWeight: FontWeight.bold,fontSize: 10 ),
                //       maxLines: 3,
                //       softWrap: false,
                //       overflow: TextOverflow.clip
                //
                //   ),
                // )

              ],
            ),
    ),
          ),
        ),
      );
  }

  // Widget _SysIndexMocWithButton(String image, String title, int index,IndexSystemIndex_provider providerIndexSystemIndex,String AppNext,AppItemModel appItemModel) {
  //   BoxFit bf = BoxFit.contain;
  //   return Consumer<IndexSystemIndex_provider>(builder: (context, cart, child) {
  //     Color colr1 =
  //     cart.index_MenuIS == index ? Colors.black : Colors.black38;
  //     Color colr2 = cart.index_MenuIS == index
  //         ? Styles.defaultGreenColor
  //         : Styles.defaultLightWhiteColor;
  //     Color colr3 = cart.index_MenuIS == index
  //         ? Styles.defaultGreenColor.withOpacity(0.5)
  //         : Styles.defaultGreyColor;
  //     return
  //       MouseRegion(
  //           onEnter: (PointerEvent pe) {
  //             _incrementEnter(pe, index,providerIndexSystemIndex);
  //           },
  //           // onHover: _updateLocation,
  //           onExit: (PointerEvent pe) {
  //             _incrementExit(pe, -1,providerIndexSystemIndex);
  //           },
  //
  //           child:
  //
  //           Tooltip(
  //             preferBelow: true,
  //             verticalOffset: 40,
  //             textStyle:TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Styles.defaultLightWhiteColor),
  //             message: title,
  //             child: Padding(
  //                 padding: const EdgeInsets.symmetric(horizontal: 6.0,vertical: 12),
  //                 child: InkWell(
  //                   onTap: () {
  //                     // providerIndexSystemIndex.setIndexMenuIS(index);
  //                     _navigateToNextScreen(context, AppNext,"",appItemModel);
  //                   },
  //                   child:
  //
  //
  //                  ,
  //
  //                 )),
  //           )
  //       );
  //   }
  //   );
  // }
}
