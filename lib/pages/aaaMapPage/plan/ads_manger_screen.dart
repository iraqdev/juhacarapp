
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juhacar/pages/aaaMapPage/message/otherOld/search_chat_massage_widget.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';


class AdsMangerScreen extends StatefulWidget {
  const AdsMangerScreen({Key? key}) : super(key: key);

  @override
  State<AdsMangerScreen> createState() => _AdsMangerScreenState();
}

class _AdsMangerScreenState extends State<AdsMangerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.5,
        backgroundColor: Colors.white,
        actions: [
          Container(
              margin: const EdgeInsets.only(top: 8),
              child: const Text(
                "الإعلانات",
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              )),
          Container(
            margin: const EdgeInsets.only(top: 5),
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_forward,
                  color: ColorsConstant.eerieBlack,
                  size: 30,
                )),
          )
        ],
      ),
      body: Column(
        children: [
          const SearchChatWidget(),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 15),
            decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      blurRadius: 24,
                      offset: const Offset(1, 6),
                      color: Colors.black.withOpacity(0.1))
                ],
                borderRadius: BorderRadius.circular(20)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.more_horiz,
                            color: ColorsConstant.graniteGray,
                            size: 30,
                          ),
                          Container(
                            alignment: Alignment.centerRight,
                            child: const Text(
                              "النترا موديل 2021 ",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "سيارات للبيع في كربلاء",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              color: ColorsConstant.graniteGray,
                              fontSize: 20,
                              height: 0.9,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    Card(
                        color: Colors.transparent,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          //set border radius more than 50% of height and width to make circle
                        ),
                        margin:
                            const EdgeInsets.only(top: 10, left: 8, right: 8),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            'https://imgd.aeplcdn.com/0x0/cw/ec/39232/Porsche-992-911-Exterior-154388.jpg?wm=0',
                            fit: BoxFit.cover,
                            height: 220,
                            width: MediaQuery.of(context).size.width,
                          ),
                        )),
                    Positioned(
                      bottom: 5,
                      left: 15,
                      child: Row(
                        children: [
                          Container(
                              width: 46,
                              height: 24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: ColorsConstant.appBlue,
                                  borderRadius: BorderRadius.circular(4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: SvgPicture.asset(
                                      ImageLinksConstant.imagesIcon,
                                      fit: BoxFit.fitHeight,
                                      height: 16,
                                      width: 16,
                                    ),
                                  ),
                                  const Text(
                                    "20",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              )),
                          const SizedBox(
                            width: 5,
                          ),
                          Container(
                            width: 26,
                            height: 24,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: ColorsConstant.appBlue,
                                borderRadius: BorderRadius.circular(4)),
                            child: Padding(
                              padding: const EdgeInsets.all(2),
                              child: SvgPicture.asset(
                                ImageLinksConstant.videoRecIcon,
                                fit: BoxFit.fitHeight,
                                height: 14,
                                width: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 12,right: 6,top: 12,bottom: 12),
                        height: 120,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F4FE),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.all(10),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 14,
                                child: SvgPicture.asset(
                                  ImageLinksConstant.dateiconIcon,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.all(10),
                              child: RichText(
                                text: const TextSpan(
                                  // Note: Styles for TextSpans must be explicitly defined.
                                  // Child text spans will inherit styles from parent
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    height: 0.9,
                                    color: Colors.black,
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: ' متبقي',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Cairo-regular',
                                            fontSize: 20)),
                                    TextSpan(
                                        text: ' 90',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Cairo-regular',
                                            fontSize: 20,
                                            color: Colors.blue)),
                                    TextSpan(
                                        text: ' يوم',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Cairo-regular',
                                            fontSize: 20)),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              child: const Text("صلاحية الإعلان"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 6,right: 12,top: 12,bottom: 12),
                        height: 120,

                        decoration: BoxDecoration(
                          color: const Color(0xFFEBF6EE),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.all(10),
                              child: CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 14,
                                  child: Radio(
                                    splashRadius: 0,
                                    value: '2',
                                    groupValue: '2',
                                    activeColor: const Color(0xFF34A853),
                                    onChanged: (v) {},
                                  )),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.all(10),
                              child: RichText(
                                text: const TextSpan(
                                  // Note: Styles for TextSpans must be explicitly defined.
                                  // Child text spans will inherit styles from parent
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    height: 0.9,
                                    color: Colors.black,
                                  ),
                                  children: <TextSpan>[
                                    TextSpan(
                                        text: ' فعال - عادي',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF34A853),
                                            fontFamily: 'Cairo-regular',
                                            fontSize: 20)),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              child: const Text("حالة الإعلان"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Container(
                            margin: const EdgeInsets.only(left: 12,right: 6,bottom: 6),

                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9F1FB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                Container(
                                  alignment: Alignment.centerRight,
                                  margin: const EdgeInsets.all(10),
                                  child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 14,
                                    child: SvgPicture.asset(
                                      ImageLinksConstant.vectoryIcon,
                                      color: const Color(0xFFB356D2),
                                    ),
                                  ),
                                ),

                                SizedBox(height: MediaQuery.of(context).size.height*0.042,),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [ Container(

                                    alignment: Alignment.centerRight,
                                    margin: const EdgeInsets.symmetric(horizontal: 10),
                                    child: const Text("تعديل",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                                  ),
                                    Container(

                                      alignment: Alignment.centerRight,
                                      margin: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                                      child: const Text("جودة الاعلان"),
                                    ),],
                                )
                              ],
                            ),
                          ),
                          Positioned(top: 0,left: 0,right: 0,child: SizedBox(
                            height: 100,

                            child: SfRadialGauge(
                              enableLoadingAnimation: true,
                              axes: <RadialAxis>[
                                RadialAxis(
                                    showAxisLine: false,
                                    showLabels: false,
                                    showTicks: false,
                                    startAngle: 180,
                                    endAngle: 360,
                                    maximum: 100,
                                    canScaleToFit: true,
                                    radiusFactor: 1,
                                    pointers: const <GaugePointer>[
                                      WidgetPointer(enableAnimation: true,value: 72,child: CircleAvatar(radius: 9,backgroundColor: Colors.white,
                                        child: CircleAvatar(radius: 5,backgroundColor: Color(0xFFFCBF49),),
                                      ),),

                                      // NeedlePointer(
                                      //     needleEndWidth: 2,needleStartWidth: 0.1,
                                      //
                                      //
                                      //     needleLength: 0.9,
                                      //     value: 40,
                                      //     knobStyle: KnobStyle(knobRadius: 0.1),
                                      //
                                      //
                                      // ),

                                    ],
                                    ranges: <GaugeRange>[
                                      GaugeRange(
                                          startValue: 0,
                                          endValue: 47.5,
                                          startWidth: 0.15,
                                          endWidth: 0.15,
                                          sizeUnit: GaugeSizeUnit.factor,
                                          color: const Color(0xFFFF7777)),
                                      GaugeRange(
                                          startValue: 48.5,
                                          endValue: 63.5,
                                          startWidth: 0.15,
                                          endWidth: 0.15,
                                          sizeUnit: GaugeSizeUnit.factor,

                                          color: const Color(0xFFFF9255)),
                                      GaugeRange(
                                          startValue: 64.5,
                                          endValue: 79.7,
                                          sizeUnit: GaugeSizeUnit.factor,
                                          startWidth: 0.15,
                                          endWidth: 0.15,
                                          color: const Color(0xFFFCBF49)),
                                      GaugeRange(

                                          startValue: 80.8,
                                          endValue: 100,
                                          startWidth: 0.15,
                                          endWidth: 0.15,
                                          sizeUnit: GaugeSizeUnit.factor,
                                          color: const Color(0xFF34A853)),
                                    ]),
                                RadialAxis(
                                  showAxisLine: false,
                                  showLabels: false,
                                  showTicks: false,
                                  startAngle: 180,
                                  endAngle: 360,
                                  maximum: 120,
                                  radiusFactor: 0.85,
                                  canScaleToFit: true,

                                  pointers: const <GaugePointer>[

                                  ],
                                ),
                              ],
                            )
                          )),
                          const Positioned(top: 20,left: 0,right: 0,child: SizedBox(
                              height: 100,

                              child:Center(child:  Text("66%",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),),
                          ))
                        ],
                      )
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 6,right: 12,bottom: 6),

                        height: 120,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2DB),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Container(
                              alignment: Alignment.centerRight,
                              margin: const EdgeInsets.all(10),
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 14,
                                child: SvgPicture.asset(
                                  ImageLinksConstant.viewIcon,
                                  color: const Color(0xFFFCBF49),
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerRight,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: const Text("228"),
                            ),
                            Directionality(textDirection: TextDirection.rtl, child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              width: 300,
                              height: 10,
                              child: const ClipRRect(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                                child: LinearProgressIndicator(
                                  value: 0.3,
                                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFCBF49)),
                                  backgroundColor: Colors.white,
                                ),
                              ),
                            ),),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [ Container(

                               alignment: Alignment.centerRight,
                               margin: const EdgeInsets.symmetric(horizontal: 10),
                               child: const Text("تمييز",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                             ),
                               Container(

                                 alignment: Alignment.centerRight,
                                 margin: const EdgeInsets.symmetric(horizontal: 5,vertical: 5),
                                 child: const Text("المشاهدات"),
                               ),],
                           )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

               Container(
                 margin: const EdgeInsets.all(10),
                 child:  const Text("تفاصيل الإعلان",style: TextStyle(
                   fontWeight: FontWeight.bold,
                   color: Colors.blue
                 ),),
               )
              ],
            ),
          ),

        ],
      ),
    );
  }
}

