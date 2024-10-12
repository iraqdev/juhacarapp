import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/ramiwork/provider/plan/plan_provider.dart';
import 'package:provider/provider.dart';

import 'check_out_plans_screen.dart';

class PlansScreen extends StatefulWidget {
  const PlansScreen({Key? key}) : super(key: key);

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Consumer<PlanProvider>(builder: (context, planProvider, child) {
        return GestureDetector(
          onTap: (planProvider.canSendData>0) ?(){

            print('ok');
            // Navigator.of(context).pushNamed('/sdf');
            //AdsMangerScreen
            //CheckOutPlansScreen
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => CheckOutPlansScreen()));
          }:() {},
          child: Container(
            margin: const EdgeInsets.only(left: 10, right: 10),
            height: 50,
            alignment: Alignment.center,
            width: double.infinity,
            decoration: BoxDecoration(
              color: (planProvider.canSendData>0) ? ColorsConstant.blue : Colors.grey.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              "اكمال عملية الشراء",
              textDirection: TextDirection.rtl,
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        );
      },),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      body: Column(
        children: [
          const PlansAppBarWithText(),
          Consumer<PlanProvider>(builder: (context, planProvider, child) {
            return Expanded(
                child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: planProvider.plansList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return PlansItem(
                  title: planProvider.plansList[index]["title"],
                  body: planProvider.plansList[index]["body"],
                  icon: planProvider.plansList[index]["icon"],
                  currentSelectedIndex: index,
                  isSelected: planProvider.plansList[index]["isSelected"],
                  plan: planProvider.plansList[index]["plans"],
                );
              },
            ));
          }),
        ],
      ),
    );
  }
}

class PlansAppBarWithText extends StatelessWidget {
  const PlansAppBarWithText({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.only(top: 45, left: 20, right: 20),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_forward),
          ),
        ),
        Column(
          children: const [
            Text(
              "اختر الباقة التي تود الاشتراك بها",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "يمكنك الاشتراك بأكثر من باقة",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ],
    );
  }
}

class PlansItem extends StatelessWidget {
  final String? title;
  final String? body;
  final String? icon;
  final bool? isSelected;
  final String? plan;
  final int? currentSelectedIndex;

  const PlansItem(
      {Key? key, this.title, this.body, this.icon, this.isSelected, this.plan,this.currentSelectedIndex})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          isDismissible: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          context: context,
          builder: (context) {
            return Wrap(
              alignment: WrapAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: 30,
                  height: 5,
                  decoration: const BoxDecoration(color: Colors.grey),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.10,
                    ),
                    Text(
                      title.toString(),
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_forward_rounded))
                  ],
                ),
                const Divider(
                  thickness: 1,
                ),
                const SizedBox(
                  height: 32,
                ),
                Consumer<PlanProvider>(
                  builder: (context, planProvider, child) {
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            planProvider.selectedIndex(currentSelectedIndex,0, "7 أيام");
                          },
                          child: SelectedContainer(
                            isSelected:(planProvider.plansList[currentSelectedIndex!]["selectedIndex"]==0)?title.toString():'',
                            groupName: title.toString(),
                            dayTime: "7 أيام",
                            price: "100 الف د.ع",
                            color: Colors.orange,
                          ),
                        ),
                        InkWell(
                          onTap: (){

                            planProvider.selectedIndex(currentSelectedIndex,1, "28 أيام");
                          },
                          child: SelectedContainer(
                            isSelected:(planProvider.plansList[currentSelectedIndex!]["selectedIndex"]==1)?title.toString():'',
                            groupName: title.toString(),
                            dayTime: "28 أيام",
                            price: "100 الف د.ع",
                            color: Colors.deepPurple,
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            planProvider.selectedIndex(currentSelectedIndex,2,"3 أشهر",);
                          },
                          child: SelectedContainer(
                            isSelected: (planProvider.plansList[currentSelectedIndex!]["selectedIndex"]==2)?title.toString():'',
                            groupName: title.toString(),
                            dayTime: "3 أشهر",
                            price: "100 الف د.ع",
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Container(
                  height: 100,
                ),
              ],
            );
          },
        );
      },
      child:Consumer(
        builder: (context, value, child) {
          return  Container(
            height: 110,
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color:(isSelected!)? Colors.blue:ColorsConstant.graniteGray3)),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: isSelected,
                        onChanged: (value) {
                          Provider.of<PlanProvider>(context,listen: false).unSelectedIndex(currentSelectedIndex);
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          (isSelected!)? Container(
                            alignment: Alignment.center,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            width: 50,
                            height: 25,
                            
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child:   Text(
                              plan.toString(),
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,color: Colors.orangeAccent, fontSize: 12),
                            ),
                          ):const SizedBox(),
                          Text(
                            title.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          SvgPicture.asset(
                            icon.toString(),
                            height: 20,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Container(
                  height: 60,
                  alignment: Alignment.centerRight,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    body.toString(),
                    textDirection: TextDirection.rtl,
                    overflow: TextOverflow.fade,
                    style: const TextStyle(fontSize: 14),
                  ),
                )
              ],
            ),
          );
        },
      )
    );
  }
}

class SelectedContainer extends StatelessWidget {
  final String? dayTime;
  final String? price;
  final String? groupName;
  final Color? color;
  final String? isSelected;

  const SelectedContainer(
      {Key? key,
      this.dayTime,
      this.price,
      this.color,
      this.groupName,
      this.isSelected})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey, width: 1)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              price.toString(),
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  dayTime.toString(),
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              SvgPicture.asset(
                ImageLinksConstant.dateiconIcon,
              ),
              IgnorePointer(child: Radio(
                  value: isSelected, groupValue: groupName, onChanged: (v) {

              }),),
              Container(
                width: 6,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8)),
                    color: color),
              ),
            ],
          )
        ],
      ),
    );
  }
}
