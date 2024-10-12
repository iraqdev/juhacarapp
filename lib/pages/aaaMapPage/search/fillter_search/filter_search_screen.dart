import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:provider/provider.dart';

import 'widgets/tab_bar_category_widget.dart';

class FilterSearchScreen extends StatefulWidget {
  const FilterSearchScreen({Key? key}) : super(key: key);

  @override
  State<FilterSearchScreen> createState() => _FilterSearchScreenState();
}

class _FilterSearchScreenState extends State<FilterSearchScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Container(
        margin: const EdgeInsets.only(left: 10, right: 10),
        height: 56,
        alignment: Alignment.center,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Text(
          "(20.000)من النتائج",
          textDirection: TextDirection.rtl,
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        leadingWidth: 100,
        leading: Container(
          margin: const EdgeInsets.only(top: 18, left: 10, right: 10),
          child: Text(
            "مسح الكل",
            style: TextStyle(fontSize: 15, color: ColorsConstant.appRed),
          ),
        ),
        actions: [
          Container(
              margin: const EdgeInsets.only(top: 8),
              child: const Text(
                "فلترة البحث",
                style: TextStyle(
                    fontSize: 25,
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
                  size: 40,
                )),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // const FilterSearch(),
            Row(
              children: [
                Expanded(
                  child: Container(
                      margin: const EdgeInsets.only(left: 10),
                      height: MediaQuery.of(context).size.height,
                      color: Colors.white,
                      child: Consumer<FilterProvider>(
                        builder: (context, filterProvider, child) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // (filterProvider.selectedIndexTabProperty == 0)
                              //     ? const CityRadioButtonWithSearch()
                              //     : (filterProvider.selectedIndexTabProperty ==
                              //             2)
                              //         ? const SliderCost()
                              //         : (filterProvider
                              //                     .selectedIndexTabProperty ==
                              //                 3)
                              //             ? const MyChickBox()
                              //             : (filterProvider
                              //                         .selectedIndexTabProperty ==
                              //                     10)
                              //                 ? const ColorGridView()
                              //                 :
                              const SizedBox()
                            ],
                          );
                        },
                      )),
                ),
                const TabBarProperty(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


