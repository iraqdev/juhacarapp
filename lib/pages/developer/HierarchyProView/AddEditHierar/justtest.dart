import 'package:flutter/material.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';

class justTestWId extends StatefulWidget {
  const justTestWId({Key? key}) : super(key: key);

  @override
  State<justTestWId> createState() => _justTestWIdState();
}

class _justTestWIdState extends State<justTestWId> {

  late  GeneralProvider_provider providerAddEditBufferProvider ;

  late List<HierarchyPropertyModel> lHierarchyPropertyModel ;
  @override
  void initState() {
    super.initState();
    providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    lHierarchyPropertyModel =  providerAddEditBufferProvider.ListHierarchyPropertyModel;
    print(lHierarchyPropertyModel.length);

  }

  Future<void> buildlth() async{
    // Fetch the data here
    print('hello');
    try{
      print(lHierarchyPropertyModel.length);

      // lHierarchyPropertyModel.sort((a, b) => a.ArDesc!.compareTo(b.ArDesc!));
      //
      // Map<String,HierarchyPropertyModel>                                      MLH1 =Map<String,HierarchyPropertyModel>() ;
      // Map<String,List<Map<String,HierarchyPropertyModel>>>                    MLH2 =Map<String,List<Map<String,HierarchyPropertyModel>>>() ;
      // Map<String,List< Map<String,List<Map<String,HierarchyPropertyModel>>>>> MLH3 =Map<String,List< Map<String,List<Map<String,HierarchyPropertyModel>>>>>() ;
      //
      // print('${lHierarchyPropertyModel.length}');
      // lHierarchyPropertyModel.forEach((element) {
      //
      //   String L3Key=element.HIndex!.substring(element.HIndex!.length-(3*1),element.HIndex!.length-(3*0));
      //   String L2Key=element.HIndex!.substring(element.HIndex!.length-(3*2),element.HIndex!.length-(3*1));
      //   String L1Key=element.HIndex!.substring(element.HIndex!.length-(3*3),element.HIndex!.length-(3*2));
      //
      //   if(int.parse(L3Key)==0&& int.parse(L2Key)==0)
      //   {
      //     MLH1[L1Key] = element;
      //     // MLH.putIfAbsent(L1Key, () => element);
      //   }
      //   else if(int.parse(L3Key)==0){
      //     Map<String,HierarchyPropertyModel> MH =  Map<String,HierarchyPropertyModel>();
      //     MH[L2Key]=element;
      //     List<Map<String,HierarchyPropertyModel>> retMH = [];
      //     retMH      = MLH2[L1Key]??[];
      //     retMH.add(MH);
      //     MLH2[L1Key]= retMH;
      //   }
      //   // else{
      //   //   // Map<String, dynamic> MH3 = {L3Key  , element} as Map<String, dynamic>;
      //   //
      //   //   //Map<String, dynamic> MH2 = {L2Key  , MH3} as Map<String, dynamic>;
      //   //   // MLH.putIfAbsent(L1Key, () => MH2);
      //   //
      //   //   Map<String,HierarchyPropertyModel> MH3 =  Map<String,HierarchyPropertyModel>();
      //   //   MH3[L3Key]=element;
      //   //   // MLH.putIfAbsent(L1Key, () => MH);
      //   //   List< Map<String,List<Map<String,HierarchyPropertyModel>>>> retMH = [];
      //   //   retMH      = (MLH3[L1Key]??[][L2Key]??[]) as List<Map<String, List<Map<String, HierarchyPropertyModel>>>>;
      //   //   retMH.add(MH);
      //   //   MLH2[L1Key]= retMH;
      //   // }
      // });
      // //https://howtoflutter.dev/dart/data-types/maps-sets/
      // //https://www.youtube.com/watch?v=yrsvM40NzjM
      //
      // // MLH.keys.toList().sort((a, b) => a.compareTo(b));
      // MLH1.keys.forEach((element1) {
      //   print(element1);
      //
      // });
      // MLH2.keys.forEach((element2) {
      //   // if(element1 == element2.){
      //   //
      //   // }
      //   print("    " + element2);
      // });
      print('bay');
    }catch(exp){
      print(exp.toString());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      height: MediaQuery.of(context).size.height - 200,
      width: MediaQuery.of(context).size.width - (Responsive.isDesktop(context)==true?228:0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child:
            SizedBox(
                height: 60,
                child:
                Row(children: [

                  Padding(   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ElevatedButton.icon(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white54,
                          padding: EdgeInsets.symmetric(
                            horizontal: defaultPadding * 1.5,
                            vertical: defaultPadding /
                                (Responsive.isMobile(context) ? 2 : 1),
                          ),
                        ),
                        onPressed: () async {

                            providerAddEditBufferProvider.setViewHierarchyPropertyModelAddEdit(0, HierarchyPropertyModel.fromMap(HierarchyPropertyModel.staticToJsonID()));

                        },
                        icon: Icon(Icons.view_agenda) ,
                        label:  Text("المعاينة الاساسية",style: TextStyle(fontSize: 16,))
                    ),
                  ),

                  //buildlth
                  Padding(   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ElevatedButton.icon(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white54,
                          padding: EdgeInsets.symmetric(
                            horizontal: defaultPadding * 1.5,
                            vertical: defaultPadding /
                                (Responsive.isMobile(context) ? 2 : 1),
                          ),
                        ),
                        onPressed: () async {

                            await buildlth();


                        },
                        icon:  Icon(Icons.view_agenda) ,
                        label:  Text("بناء الشجرة",style: TextStyle(fontSize: 16,))
                    ),
                  ),

                ],)

            ),
          ),

        ],
      ),
    );
  }
}
