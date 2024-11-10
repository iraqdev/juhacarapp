import 'package:flutter/material.dart';
import 'package:juhacar/FunServices/convertStringToHixInt.dart';
import 'package:juhacar/model/generateMOd/AnyFilterModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/provider/fillter_provider.dart';

import 'package:provider/provider.dart';

import 'FiltterWid/tab_bar_property_widget.dart';
class FilterStagePageMain extends StatefulWidget {
  final VoidCallback onFilterApplied;

  FilterStagePageMain({required this.onFilterApplied});

  @override
  _FilterStagePageMainState createState() => _FilterStagePageMainState();
}

class _FilterStagePageMainState extends State<FilterStagePageMain> {

  late MyUsersApp_Provider myUsersApp_Provider;
  late FilterProvider filterProvider;
  late GSpecialLocalDataProvider gSpecialLocalDataProvider;
  String token='';
  List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel = [];
  List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel = [];
  @override
  void initState() {
  super.initState();
  myUsersApp_Provider = Provider.of<MyUsersApp_Provider>(context, listen: false);
  token = myUsersApp_Provider.userApp.token.toString();
  filterProvider =  Provider.of<FilterProvider>(context, listen: false);
  gSpecialLocalDataProvider =  Provider.of<GSpecialLocalDataProvider>(context, listen: false);
  lATitlePropertyForAllAppModel = gSpecialLocalDataProvider.lATitlePropertyForAllAppModel.toList();
  lAValuePropertyForAllAppModel = gSpecialLocalDataProvider.lAValuePropertyForAllAppModel.toList();

  Future.microtask(() => filterProvider.ConfigurationTabProperty(lATitlePropertyForAllAppModel,lAValuePropertyForAllAppModel));

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: InkWell(
        onTap: () {
          // Call the function in the first screen
          widget.onFilterApplied();
          // Navigate back to the first screen
          Navigator.of(context).pop();
        },
        child: Container(
          margin: const EdgeInsets.only(left: 10, right: 10),
          height: 56,
          alignment: Alignment.center,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "بحث",
            textDirection: TextDirection.rtl,
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        leadingWidth: 100,
        leading: InkWell(
          onTap: (){
            filterProvider.removeAllSelected();
          },
          child: Container(
            margin: const EdgeInsets.only(top: 18, left: 2, right: 2),
            child:
    Consumer<FilterProvider>(
    builder: (context, ConsumerfilterProvider, child) {
      return Text(
        "مسح الكل ( ${filterProvider.listAnyListModelSelected.length} )",
        style: TextStyle(fontSize: 15, color: ColorsConstant.appRed),
      );

    }),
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
      body:
      SingleChildScrollView(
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
                    child:
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "تصفيه",
                              hintStyle: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic),
                              prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                              filled: true,
                              fillColor: Colors.grey[200],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(25.0)),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(25.0)),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(25.0)),
                                borderSide: BorderSide(color: Colors.blue, width: 2.0),
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                            ),
                            onChanged: (text) {
                              // Update the filter in the provider
                              Provider.of<FilterProvider>(context, listen: false).filterItems(text);
                            },
                          ),
                        ),
                        Expanded(
                          child: Consumer<FilterProvider>(
                            builder: (context, ConsumerfilterProvider, child) {
                              return Directionality(
                                textDirection: TextDirection.rtl,
                                child:


                                ConsumerfilterProvider.selectedTabProperty['ATitleProperty'].toString().trim()=='CarColor'?
                                GridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  primary: true,
                                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3, // Number of columns in the grid
                                    crossAxisSpacing: 10.0,
                                    mainAxisSpacing: 10.0, // Spacing between columns and rows
                                    mainAxisExtent: 120, // Adjust the height to fit contents properly
                                  ),
                                  itemCount: ConsumerfilterProvider.filteredItems.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    // Build your grid item here based on the index
                                    return GestureDetector(
                                      onTap: () {
                                        //ConsumerfilterProvider.changeSelectValue(ConsumerfilterProvider.selectedIndexTabProperty, ConsumerfilterProvider.filteredItems[index].idaVAlaue.toString(), vB!);

                                        bool isSelect = ConsumerfilterProvider.listAnyListModel.firstWhere(
                                              (elementSel) => elementSel.idaVAlaue.toString() == ConsumerfilterProvider.filteredItems[index].idaVAlaue.toString(),
                                          orElse: () => AnyFilterModel.fromMap(AnyFilterModel.staticToJsonID()), // Return null if no element is found
                                        ).isSelect ?? false; // Use null-aware operator to check isSelect
                                        ConsumerfilterProvider.changeSelectValue(ConsumerfilterProvider.selectedIndexTabProperty, ConsumerfilterProvider.filteredItems[index].idaVAlaue.toString(), !isSelect);

                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(top: 10),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color:   ConsumerfilterProvider.listAnyListModel.firstWhere(
                                                  (elementSel) => elementSel.idaVAlaue.toString() == ConsumerfilterProvider.filteredItems[index].idaVAlaue.toString(),
                                              orElse: () => AnyFilterModel.fromMap(AnyFilterModel.staticToJsonID()), // Return null if no element is found
                                            ).isSelect==true
                                            ?
                                            ColorsConstant.blue
                                            :
                                           Colors.transparent,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.04),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 50,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                color: Color(
                                                  hexToInteger(ConsumerfilterProvider.filteredItems[index].OtherValue.toString().replaceAll("#", "FF")),
                                                ),
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black.withOpacity(0.15),
                                                    blurRadius: 8,
                                                    offset: const Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              ConsumerfilterProvider.filteredItems[index].ValueTitle.toString(),
                                              style: TextStyle(
                                                color: ColorsConstant.graniteGray,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                )

                                :
                                ListView.builder(
                                  shrinkWrap: true,
                                  padding: const EdgeInsets.only(top: 0, left: 10, right: 10),
                                  itemCount: ConsumerfilterProvider.filteredItems.length,
                                  itemBuilder: (context, index) {
                                    final word = ConsumerfilterProvider.filteredItems[index];
                                    return InkWell(
                                      onTap: () {
                                        // Your onTap logic here
                                      },
                                      child:
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Checkbox(
                                                value: word.isSelect,
                                                onChanged: (vB) {
                                                  ConsumerfilterProvider.changeSelectValue(ConsumerfilterProvider.selectedIndexTabProperty, ConsumerfilterProvider.filteredItems[index].idaVAlaue.toString(), vB!);
                                                },
                                              ),
                                              Flexible(
                                                child: Text(
                                                  word.ValueTitle.toString(),
                                                  overflow: TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                    // fontWeight: FontWeight.bold,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 5),
                                            child: Divider(thickness: 0.3),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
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
