import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';

class SelectWalletPlanScreen extends StatefulWidget {
  const SelectWalletPlanScreen({Key? key}) : super(key: key);

  @override
  State<SelectWalletPlanScreen> createState() => _SelectWalletPlanScreenState();
}

class _SelectWalletPlanScreenState extends State<SelectWalletPlanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: GestureDetector(
        onTap: () {},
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
          const SizedBox(height: 60,),
          Container(
            alignment: Alignment.center,
            child: const Text(
              "السعر الإجمالي لشراء الباقات هو :",
              textDirection: TextDirection.rtl,
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
            ),
          ),
          const SizedBox(height: 20,),
          Container(
            alignment: Alignment.center,
            child: const Text(
              "1.100.000 د.ع",
              textDirection: TextDirection.rtl,
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height*0.18,),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            alignment: Alignment.centerRight,
            child: Text(
              "اختر طريقة الدفع",
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16,color: ColorsConstant.graniteGray),
            ),
          ),

          const MyWallet(),
            CustomPaymentWidget(title: 'زين كاش',
          image: ImageLinksConstant.zainCashIcon ),
            CustomPaymentWidget(title: 'ماستر كارد',
                image: ImageLinksConstant.masterCardIcon),
            CustomPaymentWidget(title: 'فيزا كارد',
                image: ImageLinksConstant.visaIcon),
            CustomPaymentWidget(title: 'ويسترن يونيون',
                image: ImageLinksConstant.westrenIcon),

        ],
      ),
    );
  }
}

class MyWallet extends StatelessWidget {
  const MyWallet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   Container(
      height:44 ,

      margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 6.5),
      decoration: BoxDecoration(
        color: ColorsConstant.whiteWithGray,
        border: Border.all(color:ColorsConstant.graniteGray2),
        borderRadius: BorderRadius.circular(8),

      ),
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:   [

          const Text("0.0 د.ع",textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
          Row(
            children: [
              const Text("المحفظة",textDirection: TextDirection.rtl,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
              Container(
                margin: const EdgeInsets.only(left: 15),
                width: 56,
                padding: const EdgeInsets.all(8),
                height: double.infinity,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomRight: Radius.circular(8))
                ),
                child: SvgPicture.asset(ImageLinksConstant.walletIcon,width: 20,height: 20,),
              )
            ],
          ),

        ],
      ),

    );
  }
}
class CustomPaymentWidget extends StatelessWidget {
  final String? title;
  final String? image;
  const CustomPaymentWidget({Key? key,required this.title,this.image}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   Container(
      height:44 ,

      margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 6.5),
      decoration: BoxDecoration(
        color: ColorsConstant.whiteWithGray,
        border: Border.all(color:ColorsConstant.graniteGray2),
        borderRadius: BorderRadius.circular(8),

      ),
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:   [
         const SizedBox(),

           Row(
            children: [
                Text(title.toString(),textDirection: TextDirection.rtl,style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
              Container(
                margin: const EdgeInsets.only(left: 15),
                width: 56,

                height: double.infinity,
                decoration: const BoxDecoration(

                    borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomRight: Radius.circular(8))
                ),
                child: ClipRRect(
    borderRadius: const BorderRadius.only(topRight: Radius.circular(8),bottomRight: Radius.circular(8)),
                  child: Image.asset(image.toString(),fit: BoxFit.cover,),
                )
              )
            ],
          ),

        ],
      ),

    );
  }
}