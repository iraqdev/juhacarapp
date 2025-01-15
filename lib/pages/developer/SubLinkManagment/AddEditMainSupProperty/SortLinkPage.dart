import 'package:flutter/material.dart';
import 'package:juhacar/MyToFromServer/MDbBasicInfo.dart';
import 'package:juhacar/model/juhacarModels/SubLinkModel.dart';
import 'package:juhacar/provider/MyUsersApp_Provider.dart';
import 'package:provider/provider.dart';

class SubLinkSortPage extends StatefulWidget {
  final List<SubLinkModel> SubLinkModelForSort;
  final VoidCallback onPopCallback; // Function to call on pop
  const SubLinkSortPage({Key? key, required this.SubLinkModelForSort, required this.onPopCallback}) : super(key: key);

  @override
  _SortPageState createState() => _SortPageState();
}

class _SortPageState extends State<SubLinkSortPage> {
  late List<SubLinkModel> sortedItems;
  bool HaveReorder = false;
  late MyUsersApp_Provider myUsersApp_Provider;
  @override
  void initState() {
    super.initState();
    myUsersApp_Provider =  Provider.of<MyUsersApp_Provider>(context, listen: false);
    sortedItems = List.from(widget.SubLinkModelForSort); // Clone the list to avoid modifying the original directly
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sort Items'),
        actions: [
          if (HaveReorder)
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: () async{
                // Save the reordered list to the database or state
               await  saveChanges();
              },
            ),
        ],
      ),
      body: ReorderableListView(
        children: [
          for (int i = 0; i < sortedItems.length; i++)
            ListTile(
              key: ValueKey(sortedItems[i].id), // Unique key for each item
              title: Text(sortedItems[i].SubValue.toString()),
              trailing: const Icon(Icons.drag_handle),
            ),
        ],
        onReorder: (oldIndex, newIndex) {
          setState(() {
            HaveReorder = true;

            // Adjust the newIndex if moving down
            if (newIndex > oldIndex) {
              newIndex -= 1;
            }
            // int indOld=sortedItems[oldIndex].Index!;
            // int indNew=sortedItems[newIndex].Index!;
            // sortedItems[oldIndex].Index = indNew;
            // sortedItems[newIndex].Index = indOld;
            // Perform the reordering
            final item = sortedItems.removeAt(oldIndex);
            sortedItems.insert(newIndex, item);
          });
        },
      ),
    );
  }
   
  MDbBasicInfoFun basicInfo = new MDbBasicInfoFun();
  Future<void> saveChanges() async{
    // Here you can handle saving the reordered list
    print("Saving reordered list: $sortedItems");
     
    if(HaveReorder==true){
      int jj=1;
      sortedItems.forEach((action) async {
        print(action.Index.toString() + " : "+  action.SubValue.toString());
        action.Index=jj;
        jj++;
        await basicInfo.updateDocFun(
            SubLinkModel.staticNameCollection(),
            action.id.toString(),
            action.toJson(),
            myUsersApp_Provider.userApp.token.toString(),
            context,
            2
        );
      });


    }
    setState(() {
      HaveReorder = false;
    });
  }
}

 
