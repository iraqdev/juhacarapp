import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/model/juhacarModels/SettingDepartmentModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';


class Department extends StatelessWidget {
  const Department({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Container(
      // margin: const EdgeInsets.all(10),
      decoration:
      BoxDecoration(borderRadius: BorderRadius.circular(20), boxShadow: [
        BoxShadow(
            blurRadius: 24,
            offset: const Offset(1, 6),
            color: ColorsConstant.myBlack2.withOpacity(0.1))
      ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children:buildButtonDepartment(context),
      ),
    );
  }
  
    buildButtonDepartment(BuildContext context){
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double containerHeight = screenHeight * 0.12; // Adjust as needed
    double navBarHeight = screenHeight * 0.1; // 12% of the screen height
    double iconSize = screenWidth * 0.08; // Icon size as a percentage of screen width
    double fontSize = screenWidth * 0.022; // Font size as a percentage of screen width
    double sidePadding = screenWidth * 0.04; // 5% of the screen width
    double bottomPadding = screenHeight * 0.02; // 2.5% of the screen height

    List<Widget> listWD=[];
    /*
     [
          Expanded(
              child:
              InkWell(
                onTap: (){

               goToViewModeStage(context,0);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 4),
                  height: containerHeight,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomLeft: Radius.circular(20)),
                      border: Border.all(color: Colors.white, width: 2),
                      color: const Color(0xFFF7F7F7)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: containerHeight/2,
                        width: containerHeight/2,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(19),
                          border:
                          Border.all(color: const Color(0xFFFE8788), width: 2),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFFFF7777),
                              Color(0xFFFF2727),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 15,
                                color: const Color(0xFFFF6B6B).withOpacity(0.6))
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(
                            ImageLinksConstant.lease,
                            width: containerHeight*0.3,
                            height: containerHeight*0.3,
                          ),
                        ),
                      ),
                        Text(
                        "بيع مركبات",
                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: fontSize),
                      )
                    ],
                  ),
                ),
              )),
          Expanded(
              child:
              InkWell(
                onTap: (){
                  goToViewModeStage(context,1);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 4),
                  height: containerHeight,
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      color: const Color(0xFFF7F7F7)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: containerHeight/2,
                        width: containerHeight/2,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(19),
                          border:
                          Border.all(color: const Color(0xFFB356D2), width: 2),
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFFCA60F1),
                              Color(0xFF9930BE),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 15,
                                color: const Color(0xFFC55BEC).withOpacity(0.6))
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(
                            ImageLinksConstant.carex,
                             width: containerHeight*0.3,
                            height: containerHeight*0.3,
                          ),
                        ),
                      ),
                        Text(
                        "اكسسوارات",
                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: fontSize),
                      )
                    ],
                  ),
                ),
              )),
         ,

        ]
     */
    final List<Color> transitionColors = [
      Color(0xFFFF0000), // Green
      Color(0xFF0000FF), // Blue

      Color(0xFF00FF00),// Red
      Color(0xFFFFFF00), // Yellow
    ];

    // Function to interpolate between two colors
    Color interpolateColor(Color a, Color c, double t) {
      int r = (a.red + (c.red - a.red) * t).round();
      int g = (a.green + (c.green - a.green) * t).round();
      int b = (a.blue + (c.blue - a.blue) * t).round();
      return Color.fromARGB(255, r, g, b);
    }

    // Function to get a color from the transition list based on index
    Color getColorFromIndex(int index, int maxIndex) {
      int segmentLength = (maxIndex / (transitionColors.length - 1)).floor();
      int segmentIndex = index ~/ segmentLength;
      double t = (index % segmentLength) / segmentLength.toDouble();
      if (segmentIndex >= transitionColors.length - 1) {
        return transitionColors.last;
      }
      return interpolateColor(transitionColors[segmentIndex], transitionColors[segmentIndex + 1], t);
    }
    final  gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    gSpecialLocalDataProvider.ListSettingDepartmentModel.forEachIndexed((indexD, department) {
      Color dynamicColor = getColorFromIndex(indexD,  gSpecialLocalDataProvider.ListSettingDepartmentModel.length - 1);

      if(indexD==0){
        listWD.add(
            Expanded(
                child:
                InkWell(
                  onTap: (){

                    goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 4),
                    height: containerHeight,
                    decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                            // topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20)),
                        border: Border.all(color: Colors.white, width: 2),
                        color: const Color(0xFFF7F7F7)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: containerHeight/2,
                          width: containerHeight/2,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(19),
                            border:
                            Border.all(color: const Color(0xFFFE8788), width: 2),
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFFFF7777),
                                Color(0xFFFF2727),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                  offset: const Offset(0, 4),
                                  blurRadius: 15,
                                  color: const Color(0xFFFF6B6B).withOpacity(0.6))
                            ],
                          ),
                          child:
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Image.asset(
                              // ImageLinksConstant.lease,
                              './assets/'+department.AssetsImg.toString(),
                              width: containerHeight*0.3,
                              height: containerHeight*0.3,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            department.DepartmentAr.toString(),
                            style: TextStyle(fontWeight: FontWeight.bold,fontSize: fontSize),
                          ),
                        )
                      ],
                    ),
                  ),
                ))
        );
      }
      else if(indexD==gSpecialLocalDataProvider.ListSettingDepartmentModel.length-1){

        listWD.add(
            Expanded(
            child:
            InkWell(
              onTap: (){
                goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
              },
              child: Container(
                height: containerHeight,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        // topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20)),
                    border: Border.all(color: Colors.white, width: 2),
                    color: const Color(0xFFF7F7F7)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: containerHeight/2,
                      width: containerHeight/2,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(19),
                        border:
                        Border.all(color: const Color(0xFF7CCFFF), width: 2),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF43B6FF),
                            Color(0xFF207DFF),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                              offset: const Offset(0, 4),
                              blurRadius: 15,
                              color: const Color(0xFF3EADFF).withOpacity(0.6))
                        ],
                      ),
                      child: Image.asset(
                        //ImageLinksConstant.brakeDiscs,
                        './assets/'+department.AssetsImg.toString(),
                        width: containerHeight*0.3,
                        height: containerHeight*0.3,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        // "قطع غيار",
                          department.DepartmentAr.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold,fontSize: fontSize),
                      ),
                    )
                  ],
                ),
              ),
            ))

      );
      }
      else{

        listWD.add(
            Expanded(
                child:
                InkWell(
                  onTap: (){
                    goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 4),
                    height: containerHeight,
                    decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 2),
                        color: const Color(0xFFF7F7F7)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: containerHeight/2,
                          width: containerHeight/2,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(color: dynamicColor, width: 2),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                dynamicColor.withOpacity(0.8),
                                dynamicColor.withOpacity(0.5),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(0, 4),
                                blurRadius: 15,
                                color: dynamicColor.withOpacity(0.6),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Image.asset(
                              // ImageLinksConstant.carService,
                             './assets/'+ department.AssetsImg.toString(),
                              width: containerHeight*0.3,
                              height: containerHeight*0.3,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                              department.DepartmentAr.toString(),
                            style: TextStyle(fontWeight: FontWeight.bold,fontSize: fontSize),
                          ),
                        )
                      ],
                    ),
                  ),
                ))
        );
      }

    });
        return listWD;
  }

   goToViewModeStage(BuildContext context, String department,String departmentAr) {
    final  gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);


     FilterProvider filterProvider = Provider.of<FilterProvider>(context, listen: false);
     List<SearchDynModel>? textExpr =  [];
     SearchDynModel sdm =   addToTextExpr(
       nameF: CoreMainModel.DepartmentIdFN(),
       typeF: 'string',
       haveRange: false,
       opr1: '=',
       valueF1: department.toString(),
       opr2: '',
       valueF2: '',
     );

     textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.DepartmentIdFN());
     textExpr.add(sdm);
    SearchDynModel sdm3 = addToTextExpr(
      nameF: CoreMainModel.Status_ShowFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '=',
      valueF1: 'online',
      opr2: '',
      valueF2: '',
    );
    textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.Status_ShowFN());
    textExpr.add(sdm3);

    SearchDynModel sdm4 = addToTextExpr(
      nameF: CoreMainModel.ActionBackOfficeFN(),
      typeF: 'string',
      haveRange: false,
      opr1: '!=',
      valueF1: 'reject',
      opr2: '',
      valueF2: '',
    );
    textExpr.removeWhere((element) => element.nameF ==  CoreMainModel.ActionBackOfficeFN());
    textExpr.add(sdm4);
    List<DeclareBasicField> listDeclareBasicField =[];
    listDeclareBasicField.add(new DeclareBasicField(typeProperty:CoreMainModel.DepartmentIdFN(),idProperty: department,titleProperty: departmentAr,Lock:false,indexProperty:0));
     List<SettingCategoriesModel> listCategoriesAvailable = gSpecialLocalDataProvider.ListSettingCategoriesModel.where((test)=>test.DepartmentId.toString()==department.toString()).toList();
     filterProvider.setListCategoriesAvailable(listCategoriesAvailable);
     filterProvider.setOtherExpr(1, textExpr,listDeclareBasicField);

     Navigator.of(context).pushNamed('/viewmode');
   }
}
extension on int {
  int clamp(int min, int max) {
    if (this < min) return min;
    if (this > max) return max;
    return this;
  }
}