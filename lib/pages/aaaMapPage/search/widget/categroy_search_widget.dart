import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/addQuery.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingCategoriesModel.dart';
import 'package:juhacar/provider/GSpecialLocalData_Provider.dart';
import 'package:juhacar/provider/fillter_provider.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:provider/provider.dart';


class CategorySearch extends StatelessWidget {
  const CategorySearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final  gSpecialLocalDataProvider = Provider.of<GSpecialLocalDataProvider>(context, listen: false);
    return Expanded(
        child: Column(
      children: [
        Container(
          alignment: Alignment.centerRight,
          margin: const EdgeInsets.only(left: 16, right: 16, top: 5),
          child: Text(
            "جميع الأقسام",
            style: TextStyle(
                color: ColorsConstant.myBlack2,
                fontWeight: FontWeight.bold,
                fontSize: 16),
          ),
        ),
        const SizedBox(height: 36,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children:   [

            GestureDetector(onTap:(){
                  gSpecialLocalDataProvider.ListSettingDepartmentModel.forEachIndexed((indexD, department) {
                    if("قطع غيار"==department.DepartmentAr.toString()){
                      goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                    }
                  });
            },child: MyDepartmentContainer(itsSelect:false,text: "قطع غيار",icon:  ImageLinksConstant.brakeDiscs )),
            GestureDetector(onTap:(){
              gSpecialLocalDataProvider.ListSettingDepartmentModel.forEachIndexed((indexD, department) {
                if("مراكز خدمات"==department.DepartmentAr.toString()){
                  goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                }
              });
            },child: MyDepartmentContainer(itsSelect:false,text: "مراكز خدمات",icon:  ImageLinksConstant.carService )),
            GestureDetector(onTap:(){
              gSpecialLocalDataProvider.ListSettingDepartmentModel.forEachIndexed((indexD, department) {
                print(department.DepartmentAr.toString());
                if("الاكسسوارات"==department.DepartmentAr.toString()){
                  goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                }
              });
            },child: MyDepartmentContainer(itsSelect:false,text: "اكسسوارات",icon:  ImageLinksConstant.carex )),
            GestureDetector(onTap:(){
              gSpecialLocalDataProvider.ListSettingDepartmentModel.forEachIndexed((indexD, department) {
                if("بيع مركبات"==department.DepartmentAr.toString()){
                  goToViewModeStage(context,department.Department.toString(),department.DepartmentAr.toString());
                }
              });
            },child: MyDepartmentContainer(itsSelect:false,text: "بيع مركبات",icon:  ImageLinksConstant.lease.toString())),
          ],
        )
      ],
    ));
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


class MyDepartmentContainer extends StatelessWidget {
  final String text;
  final String icon;
  final bool itsSelect;

  const MyDepartmentContainer({Key? key, required this.text,  required this.icon, required this.itsSelect}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child:  Container(
        margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        height: 35,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child:
              itsSelect==true?
              Icon(Icons.circle,color: Colors.green,size: 20,)
                  :


              Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: ColorsConstant.graniteGray,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: TextStyle(
                      color: ColorsConstant.myBlack2,
                      fontWeight: FontWeight.w500,
                      fontSize: 16),
                ),
                Padding(
                  padding: const EdgeInsets.all(4),
                  child:
                  Image.asset(
                    icon,
                    fit: BoxFit.fitHeight,
                    color: Colors.grey,
                    width: 40,
                    height: 40,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}


class MyCategoryContainer extends StatelessWidget {
  final String text;
   final String icon;
   final bool itsSelect;
   final String token;
  const MyCategoryContainer({Key? key, required this.text,  required this.icon, required this.itsSelect, required this.token}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child:  Container(
        margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 5),
        decoration: BoxDecoration(
          color: ColorsConstant.whiteWithGray,
          borderRadius: BorderRadius.circular(10),
        ),
        height: 35,
        width: MediaQuery.of(context).size.width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width:40,
              child:
              itsSelect==true?
              Icon(Icons.circle,color: Colors.green,size: 20,)
                  :


              Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: ColorsConstant.graniteGray,
              ),
            ),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                    color: ColorsConstant.myBlack2,
                    fontWeight: FontWeight.w500,
                    fontSize: 12),
                overflow: TextOverflow.fade, // Fade the text when overflowing
                softWrap: false, // Prevent wrapping
                maxLines: 1, // Ensure single-line display
               textAlign: TextAlign.end,
              ),
            ),
            SizedBox(
              width: 62,
              child: Padding(
                  padding: const EdgeInsets.all(4),
                  child:
                  Image.network(
                    //userApp.urlImageAvatar!['filename'].toString()
                    // '${firebaseUploadPublicUrl("thumbnail"+storeModel.StroeLogoImg!['filename'].toString())}',
                    '${firebaseUploadPublicUrl(icon)}',//storeModel.StroeLogoImg!['filename'].toString()}',
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      }
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    fit: BoxFit.fitHeight,
                    errorBuilder: (context, exception, stackTrack) => Icon(
                      Icons.error,
                      size: 32,
                    ),
                    height: 114,
                    width: 114,
                    // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                    headers: {
                      'Content-Type': 'application/json; charset=UTF-8',
                      'x-auth-token': token.toString(),
                    },



                  )
              ),
            ),
          ],
        ),
      ),
    );
  }
}




