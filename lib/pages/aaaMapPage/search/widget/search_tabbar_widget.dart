import 'package:flutter/material.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';

import 'package:juhacar/provider/search_provider.dart';
import 'package:provider/provider.dart';

class SearchTabBar extends StatelessWidget {
  const SearchTabBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      child: Consumer<SearchProvider>(
        builder: (context, searchProvider, child) {
          return Row(
            children: [
              // GestureDetector(
              //   onTap: (){
              //     searchProvider.changeSearchCategory(isPressCategory: false);
              //   },
              //   child: Container(
              //     alignment: Alignment.center,
              //     height: 36,
              //     width: 198,
              //     decoration: BoxDecoration(
              //         color: (searchProvider.isCategory) ? Colors.transparent : ColorsConstant.blueAccent,
              //         borderRadius: BorderRadius.circular(10)),
              //     child: Text(
              //       "سجل البحث",
              //       style: TextStyle(color: (searchProvider.isCategory) ? ColorsConstant.graniteGray : ColorsConstant.blue),
              //     ),
              //   ),
              // ),
              Expanded(
                child: GestureDetector(
                  onTap: (){
                    searchProvider.changeSearchCategory(isPressCategory: true);
                  },
                  child: Container(
                    alignment: Alignment.center,
                    height: 36,
                    decoration: BoxDecoration(
                        color:
                        (searchProvider.isCategory) ? ColorsConstant.blueAccent : Colors.transparent,
                        borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      "الاقسام",
                      style: TextStyle(color:    (searchProvider.isCategory) ? ColorsConstant.blue : ColorsConstant.graniteGray),
                    ),
                  ),
                ),
              ),

            ],
          );
        },
      )
    );
  }
}
