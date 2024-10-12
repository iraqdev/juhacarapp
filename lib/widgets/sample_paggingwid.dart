import 'package:flutter/material.dart';

class sample_paggingwid extends StatefulWidget {
  final int page ;//activeStep
  final int countpage;
  final int countdoc;
  final int limit;



  final VoidCallback onNext;
  final VoidCallback onPrev;
  final  Function onChange;
  final String sort;
  final List<String> lsort;
  final List<String> lsortDictinory;
  final Function onChangeSort;

  final Function onChangeAsce;
  final String Asce;
  const sample_paggingwid({Key? key,
    required this.page,
    required this.countpage,
    required this.countdoc,
    required this.limit,
    required this.sort,
    required this.onChangeAsce,
    required this.Asce,
    required this.lsort,
    required this.lsortDictinory,
    required this.onNext,
    required this.onPrev,
    required this.onChange,
    required this.onChangeSort

  }) : super(key: key);

  @override
  State<sample_paggingwid> createState() => _sample_paggingwidState();
}

class _sample_paggingwidState extends State<sample_paggingwid> {
  List<int> list = <int>[3, 5,10,20,50];
  List<String> listAsdc = <String>["تصاعدي","تنازلي"];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 760,
      child: Row(
        children: [
          SizedBox(width:100,child: Text('${(widget.page*widget.limit)+(widget.countdoc>0?1:0)} - ${(widget.page*widget.limit)+widget.limit<widget.countdoc?widget.limit:widget.countdoc} من ${widget.countdoc}')),
          SizedBox(width: 310,child:
          Row(children: [
            Container(
              height: 40,
              width: 3,
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
                borderRadius:   BorderRadius.all(Radius.circular(1)),
              ),

            ),
            InkWell(onTap:widget.onPrev,child: Icon(Icons.navigate_before ,color: Colors.grey,)),
            Text('${widget.page+1} من ${widget.countpage}'),
            InkWell(onTap: widget.onNext,child: Icon(Icons.navigate_next,color: Colors.grey,)),
            Container(
              height: 40,
              width: 3,
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
                borderRadius:   BorderRadius.all(Radius.circular(1)),
              ),

            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('عدد القيود المعروضة '),
            ),
            DropdownButton<int>(
              // isExpanded: true,
              value: widget.limit,
              icon: const Icon(Icons.arrow_downward),
              elevation: 16,
              style: const TextStyle(color: Colors.deepPurple),
              underline: Container(
                height: 2,
                color: Colors.deepPurpleAccent,
              ),
              onChanged:(int? value){widget.onChange(value);},
              items: list.map<DropdownMenuItem<int>>((int value) {
                return DropdownMenuItem<int>(
                  value: value,
                  child: Text(value.toString()),
                );
              }).toList(),
            ),


          ],)),
          SizedBox(width: 350,child:
          Row(children: [

            Container(
              height: 40,
              width: 3,
              decoration: const BoxDecoration(
                color: Colors.blueGrey,
                borderRadius:   BorderRadius.all(Radius.circular(1)),
              ),

            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text('ترتيب حسب '),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: DropdownButton<String>(
                value: widget.sort,
                icon: const Icon(Icons.arrow_downward),
                elevation: 16,
                style: const TextStyle(color: Colors.deepPurple),
                underline: Container(
                  height: 2,
                  color: Colors.deepPurpleAccent,
                ),
                onChanged:(String? value){widget.onChangeSort(value);},
                items: widget.lsort.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(widget.lsortDictinory[widget.lsort.indexWhere((element) => element== value.toString())] ),
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: DropdownButton<String>(
                value: widget.Asce,
                icon: const Icon(Icons.arrow_downward),
                elevation: 16,
                style: const TextStyle(color: Colors.deepPurple),
                underline: Container(
                  height: 2,
                  color: Colors.deepPurpleAccent,
                ),
                onChanged:(String? value){
                  widget.onChangeAsce(value);},
                items: listAsdc.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value.toString()),
                  );
                }).toList(),
              ),
            )
          ],)),

        ],
      ),

    );
  }
}
