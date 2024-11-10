import 'package:expandable_tree_menu/expandable_tree_menu.dart';
import 'package:flutter/material.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/model/juhacarModels/HierarchyPropertyModel.dart';
import 'package:juhacar/provider/GeneralProvider_provider.dart';
import 'package:juhacar/responsive.dart';
import 'package:provider/provider.dart';

 

class OtherViewHieraricalListPage extends StatefulWidget {
  OtherViewHieraricalListPage({Key? key}) : super(key: key);

  @override
  _OtherViewHieraricalListPageState createState() => _OtherViewHieraricalListPageState();
}

class _OtherViewHieraricalListPageState extends State<OtherViewHieraricalListPage> {
  List<TreeNode> nodes = <TreeNode>[];
  late  GeneralProvider_provider providerAddEditBufferProvider ;

  void _addData(data) {
    setState(() {
      nodes.addAll(data);
    });
  }

  Future<List<TreeNode>> fetchData() async {
    // Load the data from somewhere;
    return await _dataLoad();
  }


  Future<List<TreeNode>> _dataLoad() async {


    return [
      TreeNode<String>('Some String'),
      TreeNode<String>('Node with sub-items',
          subNodes: [
            TreeNode<String>('First sub node',
                subNodes: [
                  TreeNode<String>('First sub node'),
                  TreeNode<String>('Second sub node'),
                ]
            ),
            TreeNode<String>('Second sub node'),
          ]
      )
    ];
  }

  Future<void> buildlth() async{
    // Fetch the data here
    print('hello');
  try{

    // lHierarchyPropertyModel.sort((a, b) => a.ArDesc!.compareTo(b.ArDesc!));
    List<TreeNode> nodestmp = <TreeNode>[];
    Map<String,HierarchyPropertyModel>                                      MLH1 =Map<String,HierarchyPropertyModel>() ;
    Map<String,List<Map<String,HierarchyPropertyModel>>>                    MLH2 =Map<String,List<Map<String,HierarchyPropertyModel>>>() ;
    Map<String,List<Map<String,HierarchyPropertyModel>>>                    MLH3 =           Map<String,List<Map<String,HierarchyPropertyModel>>>  () ;

    print('${lHierarchyPropertyModel.length}');
    lHierarchyPropertyModel.forEach((element) {

      String L3Key=element.HIndex!.substring(element.HIndex!.length-(3*1),element.HIndex!.length-(3*0));
      String L2Key=element.HIndex!.substring(element.HIndex!.length-(3*2),element.HIndex!.length-(3*1));
      String L1Key=element.HIndex!.substring(element.HIndex!.length-(3*3),element.HIndex!.length-(3*2));

      if(int.parse(L3Key)==0&& int.parse(L2Key)==0)
      {
        MLH1[L1Key] = element;
        // MLH.putIfAbsent(L1Key, () => element);
      }
      else if(int.parse(L3Key)==0){
        Map<String,HierarchyPropertyModel> MH =  Map<String,HierarchyPropertyModel>();
        MH[L2Key]=element;
        List<Map<String,HierarchyPropertyModel>> retMH = [];
        retMH      = MLH2[L1Key]??[];
        retMH.add(MH);
        MLH2[L1Key]= retMH;
      }
      else{

        Map<String,HierarchyPropertyModel> MH3 =  Map<String,HierarchyPropertyModel>();
        MH3[L3Key]=element;
        List<Map<String,HierarchyPropertyModel>>  retMH = [];
        retMH       = MLH3[L1Key+L2Key]??[];
        retMH.add(MH3);
        MLH3[L1Key+L2Key]= retMH;
      }
    });
    //https://howtoflutter.dev/dart/data-types/maps-sets/
    //https://www.youtube.com/watch?v=yrsvM40NzjM

    // MLH.keys.toList().sort((a, b) => a.compareTo(b));
    MLH1.keys.forEach((element1) {
      print(element1);
      List<TreeNode<String>> nodestmpsup2 = <TreeNode<String>>[];
      MLH2.keys.forEach((element2) {
        if(element2==element1){
          //print("    " + element2);
          List<Map<String,HierarchyPropertyModel>> sublist2 = MLH2[element2]??[];

          sublist2.forEach((elementsub2) {
            elementsub2.keys.forEach((elementsub2key) {
              print( element1 +" => "+ elementsub2key);
              List<TreeNode<String>> nodestmpsup3 = <TreeNode<String>>[];
                        //for here
                        List<Map<String,HierarchyPropertyModel>>  sublist3 = [];
                         sublist3 = MLH3[element1+elementsub2key]??[];
                          sublist3.forEach((elementsub3) {
                            elementsub3.keys.forEach((elementsub3key) {
                              print( element1 +" => "+ elementsub2key + " " +" => "+ elementsub3key );
                              nodestmpsup3.add(TreeNode<String>(elementsub3[elementsub3key]!.ArTitle.toString(),));
                            });
                          });
                        //
              nodestmpsup2.add(TreeNode<String>(elementsub2[elementsub2key]!.ArTitle.toString(),subNodes: nodestmpsup3));
            });
          });
        }

      });
      nodestmp.add(TreeNode<String>(MLH1[element1]!.ArTitle.toString(),subNodes: nodestmpsup2) , );
    });
    nodes.clear();
    nodes = nodestmp;
    setState(() {
      
    });
    print('bay');
  }catch(exp){
    print(exp.toString());
  }
  }
  List<HierarchyPropertyModel> lHierarchyPropertyModel =[];
  @override
  void initState() {
    super.initState();
    providerAddEditBufferProvider = Provider.of<GeneralProvider_provider>(context, listen: false);
    lHierarchyPropertyModel =  providerAddEditBufferProvider.ListHierarchyPropertyModel;
    fetchData().then(_addData);
  }
 bool beginLoad=false;
  @override
  Widget build(BuildContext context) {
    return
      Container(
        padding: const EdgeInsets.all(15),
        height: MediaQuery.of(context).size.height - 200,
        width: MediaQuery.of(context).size.width - (Responsive.isDesktop(context)==true?228:0),
        child:
        Column(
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
                            if (beginLoad == false) {


                              providerAddEditBufferProvider.setViewHierarchyPropertyModelAddEdit(0, HierarchyPropertyModel.fromMap(HierarchyPropertyModel.staticToJsonID()));

                            }
                          },
                          icon: beginLoad == false
                              ? Icon(Icons.view_agenda)
                              : Icon(Icons.lock_clock),
                          label: beginLoad == false
                              ? Text("المعاينة الاساسية",style: TextStyle(fontSize: 16,))
                              : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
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
                            if (beginLoad == false) {

                              await buildlth();

                            }
                          },
                          icon: beginLoad == false
                              ? Icon(Icons.view_agenda)
                              : Icon(Icons.lock_clock),
                          label: beginLoad == false
                              ? Text("بناء الشجرة",style: TextStyle(fontSize: 16,))
                              : Text("جاري التحميل",style: TextStyle(fontSize: 16,))
                      ),
                    ),

                  ],)

              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                child: ExpandableTree(
                  nodes: nodes,
                  nodeBuilder: _nodeBuilder,
                  onSelect: (node) => _nodeSelected(context, node),
                ),
              ),
            ),
          ],
        ),
      ) ;

  }

  /// Handle the onTap event on a Node Widget
  void _nodeSelected(context, nodeValue) {
    final route =
    MaterialPageRoute(builder: (context) => DetailPage(value: nodeValue));
    Navigator.of(context).push(route);
  }

  /// Build the Node widget at a specific node in the tree
  Widget _nodeBuilder(context, nodeValue) {
    return Card(
        margin: EdgeInsets.symmetric(vertical: 1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(nodeValue.toString()),
        ));
  }
}



// A less contrived example would use a DataModel as type for the value
class DetailPage extends StatelessWidget {
  final value;

  const DetailPage({Key? key, this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(value.toString()),
      ),
      body: Center(
        child: Text(value.toString()),
      ),
    );
  }
}

