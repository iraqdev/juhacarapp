import 'package:flutter/material.dart';
import 'package:juhacar/model/generateMOd/AnyListModel.dart';

class MultiChoose extends StatefulWidget {
  final bool haveImage;
  final String token;
  final String title;
  final List<AnyListModel> ListAnyListModel;
  final Function onselectAnyList;

  MultiChoose({
    Key? key,
    required this.onselectAnyList,
    required this.token,
    required this.ListAnyListModel,
    required this.haveImage,
    required this.title,
  }) : super(key: key);

  @override
  State<MultiChoose> createState() => _ListValueOfPropertyViewWidCusState();
}

class _ListValueOfPropertyViewWidCusState extends State<MultiChoose> {
  String TextFilter = '';
  List<AnyListModel> LocListAnyListModel = [];
  List<AnyListModel> ListAnyListModelSelect = [];
  bool isAllSelected = false;

  void sortSelect() {
    if (ListAnyListModelSelect.length > 1) {
      ListAnyListModelSelect.sort((a, b) => b.Index!.compareTo(a.Index!));
    }
  }

  @override
  void initState() {
    super.initState();
    LocListAnyListModel = widget.ListAnyListModel.toList();
    LocListAnyListModel.forEach((action) {
      if (action.isSelect == true) {
        ListAnyListModelSelect.add(action);
      }
    });
    sortSelect();

    _textController.addListener(() {
      setState(() {
        TextFilter = _textController.text;
        if (TextFilter.trim().isNotEmpty) {
          LocListAnyListModel = LocListAnyListModel
              .where((element) => element.FilterVal
              .toString()
              .trim()
              .toLowerCase()
              .contains(TextFilter.trim().toLowerCase()))
              .toList();
        } else {
          LocListAnyListModel = widget.ListAnyListModel.toList();
        }
      });
    });
    if(LocListAnyListModel.length == ListAnyListModelSelect.length){
      isAllSelected=true;
    }

  }

  var _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _selectAll() {
    setState(() {
      isAllSelected = !isAllSelected;
      if (isAllSelected) {
        LocListAnyListModel.forEach((element) {
          element.isSelect = true;
          if (!ListAnyListModelSelect.contains(element)) {
            ListAnyListModelSelect.add(element);
          }
        });
      } else {
        LocListAnyListModel.forEach((element) {
          element.isSelect = false;
        });
        ListAnyListModelSelect.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  sortSelect();
                  widget.onselectAnyList(ListAnyListModelSelect);
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 30, right: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: const Text(
                      "حفظ",
                      style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                  ),
                ),
              ),
              Text(
                widget.title,
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close, size: 32),
              )
            ],
          ),
          Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              height: 40,
              child: ListView.builder(
                shrinkWrap: false,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(top: 15),
                itemCount: ListAnyListModelSelect.length,
                itemBuilder: (context, index) {
                  final item = ListAnyListModelSelect[index];
                  return InkWell(
                    onTap: () {
                      item.isSelect = false;
                      ListAnyListModelSelect
                          .removeWhere((test) => test.id.toString() == item.id);
                      sortSelect();
                      setState(() {});
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '${item.NameVal}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            child: const Padding(
                              padding: EdgeInsets.only(top: 2, left: 5),
                              child: Icon(
                                Icons.clear,
                                color: Colors.white,
                                size: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _textController,
              ),
            ),
          ),
          // Divider(height: 0.5,),
          GestureDetector(
            onTap: _selectAll,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                isAllSelected ? "الغاء التحديد" : "تحديد الكل",
                style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.only(top: 0, left: 10, right: 10),
              itemCount: LocListAnyListModel.length,
              itemBuilder: (context, index) {
                final item = LocListAnyListModel[index];

                return InkWell(
                  onTap: () {
                    item.isSelect = !item.isSelect!;
                    if (item.isSelect == true) {
                      ListAnyListModelSelect
                          .removeWhere((test) => test.id.toString() == item.id);
                      ListAnyListModelSelect.add(item);
                    } else {
                      ListAnyListModelSelect
                          .removeWhere((test) => test.id.toString() == item.id);
                    }
                    sortSelect();
                    setState(() {});
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: item.isSelect,
                            onChanged: (vB) {
                              item.isSelect = vB;
                              if (item.isSelect == true) {
                                ListAnyListModelSelect.removeWhere(
                                        (test) => test.id.toString() == item.id);
                                ListAnyListModelSelect.add(item);
                              } else {
                                ListAnyListModelSelect.removeWhere(
                                        (test) => test.id.toString() == item.id);
                              }
                              sortSelect();
                              setState(() {});
                            },
                          ),
                          Text(
                            item.NameVal.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        child: Divider(
                          thickness: 0.3,
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



// // MultiChoose
 //
 // import 'package:flutter/material.dart';
 // import 'package:juhacar/model/generateMOd/AnyListModel.dart';
 //
 //
 // class MultiChoose extends StatefulWidget {
 //   final bool haveImage;
 //   // final List<AnyListModel> selectVal;
 //   final String token;
 //   final String title;
 //   final List<AnyListModel> ListAnyListModel;
 //   final Function onselectAnyList;
 //   MultiChoose({
 //     Key? key,
 //     required this.onselectAnyList, required this.token,
 //     // required this.selectVal,
 //     required this.ListAnyListModel, required this.haveImage, required this.title,
 //   }) : super(key: key);
 //
 //   @override
 //   State<MultiChoose> createState() => _ListValueOfPropertyViewWidCusState();
 // }
 //
 // class _ListValueOfPropertyViewWidCusState extends State<MultiChoose> {
 //
 //   String TextFilter='';
 //   List<AnyListModel> LocListAnyListModel =[] ;
 //   List<AnyListModel> ListAnyListModelSelect=[];
 //
 //   void sortSelect(){
 //     if(ListAnyListModelSelect.length>1)
 //     ListAnyListModelSelect.sort((a, b) => b.Index!.compareTo(a.Index!));
 //   }
 //   @override
 //   void initState() {
 //     super.initState();
 //     LocListAnyListModel = widget.ListAnyListModel.toList()   ;
 //     LocListAnyListModel.forEach((action){
 //       if(action.isSelect==true){
 //         ListAnyListModelSelect.add(action);
 //       }
 //     });
 //     sortSelect();
 //
 //     _textController.addListener((){
 //       //here you have the changes of your textfield
 //       print("value 2: ${_textController.text}");
 //       //use setState to rebuild the widget
 //       setState(() {
 //         TextFilter=_textController.text;
 //         if(TextFilter.trim().length>0){
 //           LocListAnyListModel =  LocListAnyListModel.where(
 //                   (element)   => element.FilterVal.toString().trim().toLowerCase().contains(TextFilter.trim().toLowerCase())).toList();
 //         }else{
 //           LocListAnyListModel = widget.ListAnyListModel.toList() ;
 //         }
 //
 //       });
 //     });
 //   }
 //   var _textController = TextEditingController();
 //
 //   @override
 //   void dispose() {
 //     // Clean up the controller when the Widget is disposed
 //     _textController.dispose();
 //     super.dispose();
 //   }
 //
 //   @override
 //   Widget build(BuildContext context) {
 //     return
 //       Directionality(
 //         textDirection: TextDirection.rtl,
 //         child: Column(
 //           crossAxisAlignment: CrossAxisAlignment.start,
 //           children: [
 //
 //             Row(
 //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
 //               children: [
 //                 GestureDetector(
 //                   onTap: (){
 //                     sortSelect();
 //                     print(ListAnyListModelSelect.length);
 //                     widget.onselectAnyList(ListAnyListModelSelect);
 //
 //                   },child:  Container(
 //                   padding: const EdgeInsets.only(left: 30,right: 10),
 //
 //                   child: Padding(
 //                     padding: const EdgeInsets.all(16.0),
 //                     child: const Text("حفظ",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold,fontSize: 18),),
 //                   ),
 //                 ),),
 //                  Text(
 //                   widget.title,
 //                   style: TextStyle(
 //                       fontWeight: FontWeight.bold, fontSize: 16),
 //                 ),
 //                 IconButton(
 //                     onPressed: () {
 //                       Navigator.pop(context);
 //                     },
 //                     icon: const Icon(Icons.close,size: 32,))
 //               ],
 //             ),
 //             Directionality(textDirection: TextDirection.rtl, child: SizedBox(height: 40,
 //               child:
 //               ListView.builder(shrinkWrap: false,scrollDirection: Axis.horizontal,padding: const EdgeInsets.only(top: 15),
 //                 itemCount: ListAnyListModelSelect.length,
 //                 itemBuilder: (context, index) {
 //                   final item = ListAnyListModelSelect[index]; // Store the item reference
 //                 return InkWell(
 //                   onTap: (){
 //                     item.isSelect =false;// !LocListAnyListModel[index].isSelect!;
 //                     ListAnyListModelSelect.removeWhere((test)=>test.id.toString()==item.id);
 //                     sortSelect();
 //                     setState(() {});
 //                     // setState(() {
 //                     //   // print(LocListAnyListModel[index].NameVal);
 //                     //   // LocListAnyListModel[index].isSelect=false;
 //                     //
 //                     // });
 //                   },
 //                   child: Container(
 //
 //                     padding: const EdgeInsets.symmetric(horizontal: 4),
 //                     height: 30,
 //                     alignment: Alignment.center,
 //                     decoration: BoxDecoration(
 //                         color: Colors.black,
 //                         borderRadius: BorderRadius.circular(8)
 //                     ),
 //                     margin: const EdgeInsets.symmetric(horizontal: 8),
 //                     child: Row(
 //                       mainAxisAlignment: MainAxisAlignment.center,
 //                       crossAxisAlignment: CrossAxisAlignment.center,
 //                       children:   [
 //
 //                         Text('${item.NameVal}' ,style: const TextStyle(
 //                             color: Colors.white,fontSize: 12,
 //                             fontWeight: FontWeight.bold
 //                         ),),
 //                         const SizedBox(width: 5,),
 //                         GestureDetector(
 //
 //                           child:  const Padding(padding: EdgeInsets.only(top: 2,left: 5),child: Icon(Icons.clear,color: Colors.white,size: 15,),),
 //                         ),
 //                       ],
 //                     ),
 //                   ),
 //                 );
 //               },),),),
 //             SizedBox(
 //               height: 50,
 //               child: Padding(
 //                 padding: const EdgeInsets.all(8.0),
 //                 child: TextField(
 //                   controller: _textController,
 //                 ),
 //               ),
 //             ),
 //             Expanded(
 //               child:
 //
 //               ListView.builder(
 //
 //                 shrinkWrap: true,
 //                 padding: const EdgeInsets.only(
 //                     top: 0, left: 10, right: 10),
 //                 itemCount: LocListAnyListModel.length,
 //                 itemBuilder: (context, index) {
 //                   final item = LocListAnyListModel[index]; // Store the item reference
 //
 //                   return InkWell(
 //                     onTap: () {
 //                       item.isSelect = !item.isSelect!; // Update the item directly
 //                       if( item.isSelect ==true){
 //                         ListAnyListModelSelect.removeWhere((test)=>test.id.toString()==item.id);
 //                         ListAnyListModelSelect.add(item);
 //
 //                       }else{
 //                         ListAnyListModelSelect.removeWhere((test)=>test.id.toString()==item.id);
 //
 //                       }
 //                       sortSelect();
 //                       setState(() {
 //
 //                       });
 //                       // setState(() {
 //                       //   LocListAnyListModel[index].isSelect = !LocListAnyListModel[index].isSelect!;
 //                       // });
 //                       // Navigator.pop(context);
 //                     },
 //                     child:  Column(
 //                       mainAxisAlignment:
 //                       MainAxisAlignment.start,
 //                       crossAxisAlignment:
 //                       CrossAxisAlignment.end,
 //                       children: [
 //                         Row(
 //                           mainAxisAlignment: MainAxisAlignment.start,
 //                           crossAxisAlignment: CrossAxisAlignment.center,
 //                           children: [
 //                             Checkbox(value: item.isSelect, onChanged: (vB){
 //
 //
 //
 //                                 item.isSelect=vB;
 //                                 if( item.isSelect ==true){
 //                                   ListAnyListModelSelect.removeWhere((test)=>test.id.toString()==item.id);
 //                                   ListAnyListModelSelect.add(item);
 //
 //                                 }else{
 //                                   ListAnyListModelSelect.removeWhere((test)=>test.id.toString()==item.id);
 //
 //                                 }
 //                                 sortSelect();
 //                                 setState(() {
 //                               });
 //                             }),
 //                             Text(
 //                               item.NameVal.toString(),
 //                               style: const TextStyle(
 //                                   fontWeight: FontWeight.bold,
 //                                   fontSize: 16),
 //                             ),
 //
 //                           ],
 //                         ),
 //                         const Padding(
 //                           padding: EdgeInsets.symmetric(
 //                               horizontal: 5),
 //                           child: Divider(thickness: 0.3,),
 //                         )
 //                       ],
 //                     ),
 //                   );
 //               },
 //                              ),
 //             ),
 //
 //             // Container(
 //             //   height: MediaQuery.of(context).size.height * 0.4,
 //             // ),
 //           ],
 //         ),
 //       );
 //
 //   }
 //
 //
 //
 //
 //
 //
 //
 //
 //
 //
 //
 // }
 //
