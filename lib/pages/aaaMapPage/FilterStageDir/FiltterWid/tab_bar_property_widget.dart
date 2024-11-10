import 'package:flutter/material.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:provider/provider.dart';


class TabBarProperty extends StatelessWidget {
  const TabBarProperty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 175,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.01),
              offset: const Offset(-14, 28),
              blurRadius: 31),
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              offset: const Offset(-4, 7),
              blurRadius: 17),
        ]),
        child: Consumer<FilterProvider>(
          builder: (context, filterTabBarProvider, child) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: filterTabBarProvider.TabList.length,
              itemBuilder: (context, index) {
                return
                  index<filterTabBarProvider.TabList.length-1?
                  GestureDetector(
                  onTap: () {
                    filterTabBarProvider.changeProperty(index: index);
                  },
                  child: Container(
                    alignment: Alignment.centerRight,
                    height: 34,
                    margin: const EdgeInsets.only(right: 21),
                    padding: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                        color: (index !=
                            filterTabBarProvider.selectedIndexTabProperty)
                            ? Colors.transparent
                            : ColorsConstant.blueAccent,
                        border: Border(
                            left: BorderSide(
                                color: ColorsConstant.graniteGray3, width: 0.5),
                            right: (index !=
                                filterTabBarProvider
                                    .selectedIndexTabProperty)
                                ? const BorderSide(
                                color: Colors.transparent, width: 1)
                                : BorderSide(
                                color: ColorsConstant.blue, width: 5),
                            bottom: BorderSide(
                                color: ColorsConstant.graniteGray3,
                                width: 0.8))),
                    child: Text(
                      filterTabBarProvider.TabList[index]["name"],
                      style: TextStyle(
                          color: (filterTabBarProvider.TabList[index]
                          ["isActive"])
                              ? (index !=
                              filterTabBarProvider
                                  .selectedIndexTabProperty)
                              ? Colors.black
                              : ColorsConstant.blue
                              : Colors.grey,
                          fontSize: 14),
                    ),
                  ),
                )
                :
                  GestureDetector(
                    onTap: () {
                      filterTabBarProvider.changeProperty(index: index);
                    },
                    child: Container(
                      alignment: Alignment.centerRight,
                      height: 306,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            alignment: Alignment.centerRight,
                            height: 34,
                            margin: const EdgeInsets.only(right: 21),
                            padding: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                                color: (index !=
                                    filterTabBarProvider.selectedIndexTabProperty)
                                    ? Colors.transparent
                                    : ColorsConstant.blueAccent,
                                border: Border(
                                    left: BorderSide(
                                        color: ColorsConstant.graniteGray3, width: 0.5),
                                    right: (index !=
                                        filterTabBarProvider
                                            .selectedIndexTabProperty)
                                        ? const BorderSide(
                                        color: Colors.transparent, width: 1)
                                        : BorderSide(
                                        color: ColorsConstant.blue, width: 5),
                                    // bottom: BorderSide(
                                    //     color: ColorsConstant.graniteGray3,
                                    //     width: 0.8)
                                    //
                                )),
                            child: Text(
                              filterTabBarProvider.TabList[index]["name"],
                              style: TextStyle(
                                  color: (filterTabBarProvider.TabList[index]
                                  ["isActive"])
                                      ? (index !=
                                      filterTabBarProvider
                                          .selectedIndexTabProperty)
                                      ? Colors.black
                                      : ColorsConstant.blue
                                      : Colors.grey,
                                  fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ;
              },
            );
          },
        ));
  }
}
