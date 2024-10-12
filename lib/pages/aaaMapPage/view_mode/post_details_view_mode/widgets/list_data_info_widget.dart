import 'package:flutter/material.dart';
import 'package:juhacar/model/generateMOd/GroupForListViewModel.dart';
import 'package:juhacar/model/juhacarModels/ATitlePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/SettingSchemaModel.dart';
import 'package:juhacar/ramiwork/app_constants/colorsConstant.dart';


class ListDataInfo extends StatefulWidget {
  final   CoreMainModel coreMainModel;
  final   List<ATitlePropertyForAllAppModel> lATitlePropertyForAllAppModel;
  final   List<AValuePropertyForAllAppModel> lAValuePropertyForAllAppModel;
  final SettingSchemaModel settingSchemaModel;
  ListDataInfo({Key? key,  required this.lATitlePropertyForAllAppModel, required this.lAValuePropertyForAllAppModel, required this.settingSchemaModel, required this.coreMainModel}) : super(key: key);

  @override
  State<ListDataInfo> createState() => _ListDataInfoState();
}

class _ListDataInfoState extends State<ListDataInfo> {


  List<ItemInGroupForListViewModel> groupedData=[];
  int reqCount=0;
  @override
  void initState() {
    super.initState();
    int index=0;

   widget.settingSchemaModel.SchemaDetails!.forEach((elementSchemaDetails) {

     widget.coreMainModel.ListAttributes!.forEach((elementCoreDetailesModel) {
       if(elementSchemaDetails.TitleProperty.toString().trim()==elementCoreDetailesModel.AProperty.toString().trim()){
         if(elementSchemaDetails.RequiredOrOptional=='Required' || elementSchemaDetails.SingleOrMultiOrLock=='Lock' ){
           reqCount++;
         }
         String AProperty =   widget.lATitlePropertyForAllAppModel.firstWhere((elementATitleProperty) => elementATitleProperty.ATitlePropertyDeclareName.toString().trim()==elementCoreDetailesModel.AProperty.toString().trim(),orElse: ()=>ATitlePropertyForAllAppModel.fromMap(ATitlePropertyForAllAppModel.staticToJsonID())).ATitlePropertyValAr.toString();//ATitlePropertyValAr.toString()  // coreDetailesModel.AProperty.toString(),;
         String AValueId =
         elementCoreDetailesModel.AProperty.toString().trim()=='YearMake'?
         elementCoreDetailesModel.AValueId.toString()
             :
         widget.lAValuePropertyForAllAppModel.firstWhere((elementAValue) => elementAValue.id.toString()==elementCoreDetailesModel.AValueId.toString(),orElse: ()=>AValuePropertyForAllAppModel.fromMap(AValuePropertyForAllAppModel.staticToJsonID())).AValueDescpAr.toString() ;

         bool itsMulti=false;
          if(elementSchemaDetails.SingleOrMultiOrLock=='Multi'){
            itsMulti=true;
            if(groupedData.last.titleGroup.toString()!=AProperty){
              ItemInGroupForListViewModel itemInGroupForListViewModelHin = new ItemInGroupForListViewModel(
                  index,
                  AProperty,
                  '',
                  '',
                  itsMulti,
                  true
              );
              groupedData.add(itemInGroupForListViewModelHin);
            }
            ItemInGroupForListViewModel itemInGroupForListViewModel = new ItemInGroupForListViewModel(
                index,
                AProperty,
                '',
                AValueId,
                itsMulti,
                false

            );
            groupedData.add(itemInGroupForListViewModel);
          }else{
            ItemInGroupForListViewModel itemInGroupForListViewModel = new ItemInGroupForListViewModel(
                index,
                '',
                AProperty,
                AValueId,
                false,
                false

            );
            groupedData.add(itemInGroupForListViewModel);
          }


       }
     });

   });
   if(reqCount==0){
     reqCount=1;
   }
  }
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 40,
          margin: const EdgeInsets.only(left: 15, right: 15, top: 15),
          alignment: Alignment.centerRight,
          child: Text(
            "المعلومات",
            textDirection: TextDirection.rtl,
            style: TextStyle(
                height: 1.0,
                color: ColorsConstant.eerieBlack,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
        ),


        ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 15),
          itemCount: isExpanded ? groupedData.length : groupedData.length>reqCount?reqCount:groupedData.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return
              // (index >2)
              //   ? const MoreDataButton()
              //   :
              ItemInfoData(
                itemInGroupForListViewModel: groupedData[index],
                    currentIndex: index,
                    lengthList:groupedData.length,
                  );
          },
        ),
        // const SizedBox(height: 10,),
        groupedData.length > reqCount?
        InkWell(
          onTap: (){
            setState(() {
              isExpanded = !isExpanded; // Toggle between limited and expanded view
            });
          },
          child:    Container(
            height: 30,
            margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.35, vertical: 4),
            decoration: BoxDecoration(
              color: !isExpanded? ColorsConstant.appBlue2 : ColorsConstant.graniteGray2,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children:   [
                Padding(
                    padding: EdgeInsets.all(1),
                    child: Icon(
                      !isExpanded ?    Icons.keyboard_arrow_down_outlined: Icons.keyboard_arrow_up_outlined,
                      color: Colors.white,
                      size: 25,
                    )),
                Text(
                  !isExpanded ? "عرض اكثر" : "عرض اقل",
                  style: TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        )
        :
        SizedBox.shrink()
        ,
      ],
    );
  }


}

class ItemInfoData extends StatelessWidget {
  final ItemInGroupForListViewModel itemInGroupForListViewModel;
  final int currentIndex;
  final int lengthList;
    ItemInfoData({Key? key, required this.itemInGroupForListViewModel, required this.currentIndex, required this.lengthList })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        margin: const EdgeInsets.only(left: 40, right: 15),
        child: Column(
          children: [
            itemInGroupForListViewModel.itsHeaderGroup==true?
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 10,),
                Expanded(
                    flex: 3,
                    child: Text(
                      itemInGroupForListViewModel.titleGroup.toString(),

                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          height: 1.0,
                          color: ColorsConstant.eerieBlack,
                          fontSize: 14,
                          fontWeight: FontWeight.bold),
                    ))
              ],
            )
                :
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(width: 30,),
        //settingSchemaModel.SchemaDetails!.firstWhere((elementSD)=>elementSD.TitleProperty.toString().trim()== coreDetailesModel.AProperty.toString(),orElse:()=> SettingSchemaDetailsModel.fromMap(SettingSchemaDetailsModel.staticToJsonID()) ).SingleOrMultiOrLock!='Multi'?
        //         itemInGroupForListViewModel.isMultiItem==false?
        Expanded(
                  flex: 2,
                  child: SizedBox(
                    width: 100,
                    child: Text(
                      itemInGroupForListViewModel.titleItemInGroup.toString(),
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          height: 1.0,
                          color: ColorsConstant.eerieBlack,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                )
             // :SizedBox(width: 30,)
                ,
                Expanded(
                    flex: 3,
                    child: Text(
                      itemInGroupForListViewModel.ValueitemInGroup.toString(),

                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                          height: 1.0,
                          color: ColorsConstant.eerieBlack,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                    ))
              ],
            ),
            // (currentIndex == lengthList-1)
            //                 ? const SizedBox(height: 50,)
            //                 :
            const Divider(
                    thickness: 0.5,
                  ),
          ],
        ),
      ),
    );
  }
}


