import 'package:flutter/material.dart';
// import 'package:juhacar/pages/aaaMapPage/ManageStore/store_profile_screen.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';


class CreateMarketBuyAdsScreen extends StatelessWidget {
  const CreateMarketBuyAdsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Center(
              child: Container(
                alignment: Alignment.center,
                width: 350,
                height: 272,
                decoration:
                BoxDecoration(color: const Color(0xFFF7F7F7), boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 24,
                      offset: const Offset(1, 6))
                ]),
                child: Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.064,
                    ),
                    const Text(
                      "تم انشاء متجرك بنجاح",
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFamily: 'Cairo-bold'),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.050,
                    ),
                    GestureDetector(
                      onTap: () {
                        // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  StoreProfileScreen()));
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        height: 56,
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: ColorsConstant.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "شراء باقة لتميز متجرك واعلاناتك",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  StoreProfileScreen()));
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        height: 56,
                        alignment: Alignment.center,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorsConstant.appRed),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "العودة القائمة الرئيسية",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              color: ColorsConstant.appRed, fontSize: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.20,
              left: MediaQuery.of(context).size.height * 0.15,
              child: Image.asset(
                ImageLinksConstant.marketingImage,
                height: 150,
              ),
            )
          ],
        ));
  }
}
