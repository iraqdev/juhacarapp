//MainWalletStage
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'PurchasesHistoryPlanPage.dart';
import 'WalletOptions.dart';
class MainWalletStage extends StatefulWidget {
  const MainWalletStage({Key? key}) : super(key: key);

  @override
  State<MainWalletStage> createState() => _MainWalletStageState();
}

class _MainWalletStageState extends State<MainWalletStage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الباقات والمحفظة'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [



            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                width: 392,
                height: 24,
                child:

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    InkWell(
                      onTap: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>const PurchasesHistoryPlanPage()));
                      },
                      child: Container(
                        width: 200,
                        height: 24,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(),
                              child: SvgPicture.asset(
                                'assets/icons/timepast.svg',
                                // color: Colors.b,
                                fit: BoxFit.fitHeight,
                                height: 14,
                                width: 14,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'سجل شراء الباقات',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Color(0xFF0A84FF),
                                fontSize: 16,
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w600,
                                height: 0.07,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      'الباقات التي اشتركت بها',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                        height: 0.07,
                      ),
                    ),
                  ],
                )

              ),
            ),
            Container(
              // width: 394,
              height: 259,
              child:
              Stack(
                children: [
                  Positioned(
                    left: 0,
                    right: 0,
                    top: -0.29,
                    child:
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        height: 74,
                        clipBehavior: Clip.antiAlias,
                        decoration: ShapeDecoration(
                          color: Color(0xFF1A535C),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(width: 2, color: Colors.white),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child:
                        Directionality(
                          textDirection: TextDirection.rtl,
                          child:
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 16.0),
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  margin: EdgeInsets.only(right: 16, ),
                                  child: SvgPicture.asset(
                                    'assets/icons/HighlightFilms.svg',
                                    // color: Colors.b,
                                    fit: BoxFit.fitHeight,
                                    height: 14,
                                    width: 14,
                                  ),
                                ),
                              ),
                              Expanded(

                                child:
                                Padding(
                                  padding: const EdgeInsets.only(right: 12.0,top: 16.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'باقة الريلز',
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontFamily: 'Cairo',
                                          fontWeight: FontWeight.w700,
                                          height: 1.5,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(horizontal:16),
                                            child: Text(
                                              'المتبقي',
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontFamily: 'Cairo',
                                                fontWeight: FontWeight.w600,
                                                height: 1.5,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(horizontal:16),
                                            child: Text(
                                              '26 يوم',
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontFamily: 'Cairo',
                                                fontWeight: FontWeight.w700,
                                                height: 1.5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )

                      ),
                    )

                  ),
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 52.71,
                      child:
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Container(
                            height: 74,
                            clipBehavior: Clip.antiAlias,
                            decoration: ShapeDecoration(
                              color: Color(0xFF4ECDC4),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 2, color: Colors.white),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child:
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child:
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      margin: EdgeInsets.only(right: 16, ),
                                      child: SvgPicture.asset(
                                        'assets/icons/HighlightFilms.svg',
                                        // color: Colors.b,
                                        fit: BoxFit.fitHeight,
                                        height: 14,
                                        width: 14,
                                      ),
                                    ),
                                  ),
                                  Expanded(

                                    child:
                                    Padding(
                                      padding: const EdgeInsets.only(right: 12.0,top: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            ' باقة العروض مميزة',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w700,
                                              height: 1.5,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  'المتبقي',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  '26 يوم',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w700,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )

                        ),
                      )

                  ),
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 105.71,
                      child:
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Container(
                            height: 74,
                            clipBehavior: Clip.antiAlias,
                            decoration: ShapeDecoration(
                              color: Color(0xFFFF6B6B),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 2, color: Colors.white),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child:
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child:
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      margin: EdgeInsets.only(right: 16, ),
                                      child: SvgPicture.asset(
                                        'assets/icons/HighlightFilms.svg',
                                        // color: Colors.b,
                                        fit: BoxFit.fitHeight,
                                        height: 14,
                                        width: 14,
                                      ),
                                    ),
                                  ),
                                  Expanded(

                                    child:
                                    Padding(
                                      padding: const EdgeInsets.only(right: 12.0,top: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'باقة اسال جحا',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w700,
                                              height: 1.5,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  'المتبقي',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  '26 يوم',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w700,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )

                        ),
                      )

                  ),
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 154.71,
                      child:
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Container(
                            height: 74,
                            clipBehavior: Clip.antiAlias,
                            decoration: ShapeDecoration(
                              color: Color(0xFFF7F7F7),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 2, color: Colors.white),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child:
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child:
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      margin: EdgeInsets.only(right: 16, ),
                                      child: SvgPicture.asset(
                                        'assets/icons/HighlightFilms.svg',
                                        // color: Colors.b,
                                        fit: BoxFit.fitHeight,
                                        height: 14,
                                        width: 14,
                                      ),
                                    ),
                                  ),
                                  Expanded(

                                    child:
                                    Padding(
                                      padding: const EdgeInsets.only(right: 12.0,top: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'باقة عروض تمييز المتجر',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Color(0xFF606060),
                                              fontSize: 16,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w700,
                                              height: 0.07,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child:  Text(
                                                  'غير مفعلة',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Color(0xFF606060),
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w600,
                                                    height: 0.08,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child:
                                                SvgPicture.asset(
                                                  'assets/icons/HighlightFilms.svg',
                                                  // color: Colors.b,
                                                  fit: BoxFit.fitHeight,
                                                  height: 14,
                                                  width: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )

                        ),
                      )

                  ),
                  Positioned(
                      left: 0,
                      right: 0,
                      top: 202.71,
                      child:
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Container(
                            height: 74,
                            clipBehavior: Clip.antiAlias,
                            decoration: ShapeDecoration(
                              color: Color(0xFF0A84FF),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(width: 2, color: Colors.white),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child:
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child:
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      margin: EdgeInsets.only(right: 16, ),
                                      child: SvgPicture.asset(
                                        'assets/icons/HighlightFilms.svg',
                                        // color: Colors.b,
                                        fit: BoxFit.fitHeight,
                                        height: 14,
                                        width: 14,
                                      ),
                                    ),
                                  ),
                                  Expanded(

                                    child:
                                    Padding(
                                      padding: const EdgeInsets.only(right: 12.0,top: 16.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'باقة الإعلانات الرئيسية',
                                            textAlign: TextAlign.right,
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontFamily: 'Cairo',
                                              fontWeight: FontWeight.w700,
                                              height: 1.5,
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  'المتبقي',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.symmetric(horizontal:16),
                                                child: Text(
                                                  '26 يوم',
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontFamily: 'Cairo',
                                                    fontWeight: FontWeight.w700,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )

                        ),
                      )

                  ),







                ],
              ),
            ),
            //شراء الان
            GestureDetector(
              onTap: (){
                Navigator.of(context).pushNamed('/planscreen');
              },
              child: Container(
                width: 364,
                height: 56,
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment(-0.99, -0.11),
                    end: Alignment(0.99, 0.11),
                    colors: [Color(0xFFFE6267), Color(0xFFDF0C7A)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'شراء باقة الان',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w700,
                        height: 0.06,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20,
              child: Divider(
                indent: 30,
                    endIndent: 30,

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Container(
                  width: 392,
                  height: 24,
                  child:

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [


                      Text(
                        'رصيد المحفظة',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          height: 0.07,
                        ),
                      ),
                    ],
                  )

              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Container(
                  width: 392,
                  height: 24,
                  child:

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [


                      Text(
                        '52,000 IQD',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          height: 0.07,
                        ),
                      ),
                    ],
                  )

              ),
            ),
            SizedBox(height: 15,),

            WalletOptions()
            // Column(
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.symmetric(vertical: 8.0),
            //       child: Container(
            //         width: 394,
            //         height: 44,
            //         padding: const EdgeInsets.only(left: 249),
            //         clipBehavior: Clip.antiAlias,
            //         decoration: ShapeDecoration(
            //           color: Color(0xFFF7F7F7),
            //           shape: RoundedRectangleBorder(
            //             side: BorderSide(width: 1, color: Color(0xFFE6E6E6)),
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         child: Row(
            //           mainAxisSize: MainAxisSize.min,
            //           mainAxisAlignment: MainAxisAlignment.end,
            //           crossAxisAlignment: CrossAxisAlignment.center,
            //           children: [
            //             Text(
            //               'زين كاش',
            //               textAlign: TextAlign.right,
            //               style: TextStyle(
            //                 color: Color(0xFF282828),
            //                 fontSize: 16,
            //                 fontFamily: 'Cairo',
            //                 fontWeight: FontWeight.w700,
            //                 height: 0.07,
            //               ),
            //             ),
            //             const SizedBox(width: 12),
            //             Container(
            //               width: 56,
            //               height: 44,
            //               decoration: BoxDecoration(
            //                 image: DecorationImage(
            //                   image:AssetImage('assets/icons/zaincash.png'),//assets/icons/master.png//assets/icons/visa.png//assets/icons/zaincash.png
            //                   fit: BoxFit.fill,
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ),
            //     Padding(
            //       padding: const EdgeInsets.symmetric(vertical: 8.0),
            //       child: Container(
            //         width: 394,
            //         height: 44,
            //         padding: const EdgeInsets.only(left: 249),
            //         clipBehavior: Clip.antiAlias,
            //         decoration: ShapeDecoration(
            //           color: Color(0xFFF7F7F7),
            //           shape: RoundedRectangleBorder(
            //             side: BorderSide(width: 1, color: Color(0xFFE6E6E6)),
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         child: Row(
            //           mainAxisSize: MainAxisSize.min,
            //           mainAxisAlignment: MainAxisAlignment.end,
            //           crossAxisAlignment: CrossAxisAlignment.center,
            //           children: [
            //             Text(
            //               'فيزا',
            //               textAlign: TextAlign.right,
            //               style: TextStyle(
            //                 color: Color(0xFF282828),
            //                 fontSize: 16,
            //                 fontFamily: 'Cairo',
            //                 fontWeight: FontWeight.w700,
            //                 height: 0.07,
            //               ),
            //             ),
            //             const SizedBox(width: 12),
            //             Container(
            //               width: 56,
            //               height: 44,
            //               decoration: BoxDecoration(
            //                 image: DecorationImage(
            //                   image:AssetImage('assets/icons/visa.png'),//assets/icons/master.png//assets/icons/visa.png//assets/icons/zaincash.png
            //                   fit: BoxFit.fill,
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ),
            //     Padding(
            //       padding: const EdgeInsets.symmetric(vertical: 8.0),
            //       child: Container(
            //         width: 394,
            //         height: 44,
            //         padding: const EdgeInsets.only(left: 249),
            //         clipBehavior: Clip.antiAlias,
            //         decoration: ShapeDecoration(
            //           color: Color(0xFFF7F7F7),
            //           shape: RoundedRectangleBorder(
            //             side: BorderSide(width: 1, color: Color(0xFFE6E6E6)),
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //         ),
            //         child: Row(
            //           mainAxisSize: MainAxisSize.min,
            //           mainAxisAlignment: MainAxisAlignment.end,
            //           crossAxisAlignment: CrossAxisAlignment.center,
            //           children: [
            //             Text(
            //               'ماستر كارد',
            //               textAlign: TextAlign.right,
            //               style: TextStyle(
            //                 color: Color(0xFF282828),
            //                 fontSize: 16,
            //                 fontFamily: 'Cairo',
            //                 fontWeight: FontWeight.w700,
            //                 height: 0.07,
            //               ),
            //             ),
            //             const SizedBox(width: 12),
            //             Container(
            //               width: 56,
            //               height: 44,
            //               decoration: BoxDecoration(
            //                 image: DecorationImage(
            //                   image:AssetImage('assets/icons/master.png'),//assets/icons/master.png//assets/icons/visa.png//assets/icons/zaincash.png
            //                   fit: BoxFit.fill,
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
