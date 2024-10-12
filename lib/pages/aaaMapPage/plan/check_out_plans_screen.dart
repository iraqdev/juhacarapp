import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

import 'select_wallet_plan_screen.dart';


class CheckOutPlansScreen extends StatefulWidget {
  const CheckOutPlansScreen({Key? key}) : super(key: key);

  @override
  State<CheckOutPlansScreen> createState() => _CheckOutPlansScreenState();
}

class _CheckOutPlansScreenState extends State<CheckOutPlansScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: GestureDetector(
        onTap: () {

          Navigator.of(context).push(MaterialPageRoute(builder: (context) => SelectWalletPlanScreen()));
        },
        child: Container(
          margin: const EdgeInsets.only(left: 10, right: 10),
          height: 50,
          alignment: Alignment.center,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorsConstant.blue,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            "الاستمرار للدفع",
            textDirection: TextDirection.rtl,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        actions: [
          Container(
              margin: const EdgeInsets.only(top: 8),
              child: const Text(
                "عملية الشراء",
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
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.47,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  height: 60,
                  margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blue,width: 1.5)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                    Row(children: [
                      const Text("300 الف د.ع",textDirection: TextDirection.rtl,),

                      Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        width: 50,
                        height: 25,

                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(5)
                        ),
                        child:   const Text(
                          "3 اشهر",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,color: Colors.orangeAccent, fontSize: 12),
                        ),
                      ),
                    ],),
                      Row(
                        children: [
                          const Text(" باقة العروض مميزة",textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                          Checkbox(value: true, onChanged: (v){})
                        ],
                      )

                    ],
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Divider(
              thickness: 1,
            ),
          ),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 15),
        child:   Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("1.100.000 د.ع",textDirection: TextDirection.rtl,style: TextStyle(
              fontWeight: FontWeight.bold
            ),),
            Text("السعر الإجمالي لشراء الباقات هو :",textDirection: TextDirection.rtl,style: TextStyle(
                fontWeight: FontWeight.bold
            ),),

          ],
        ),)
        ],
      ),
    );
  }
}
