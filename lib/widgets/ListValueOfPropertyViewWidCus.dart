import 'package:flutter/material.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/model/juhacarModels/AValuePropertyForAllAppModel.dart';


//https://copyprogramming.com/howto/flutter-listview-get-item-from-text-widget


class ListValueOfPropertyViewWidCus extends StatefulWidget {
  final String textProperty;
  final String TextAVAlue;
  final String token;
  final  Map<String,List<AValuePropertyForAllAppModel>> MapListAValuePropertyForAll ;
  final Function onselect;
  ListValueOfPropertyViewWidCus({
    Key? key, required this.textProperty, required this.TextAVAlue, required this.MapListAValuePropertyForAll, required this.onselect, required this.token,
  }) : super(key: key);

  @override
  State<ListValueOfPropertyViewWidCus> createState() => _ListValueOfPropertyViewWidCusState();
}

class _ListValueOfPropertyViewWidCusState extends State<ListValueOfPropertyViewWidCus> {

  String TextFilter='';
  List<AValuePropertyForAllAppModel> LocListAValuePropertyForAll =[] ;
  @override
  void initState() {
    super.initState();
    LocListAValuePropertyForAll = widget.MapListAValuePropertyForAll[widget.textProperty] != null?widget.MapListAValuePropertyForAll[widget.textProperty]!.toList() : [] ;
    _textController.addListener((){
      //here you have the changes of your textfield
      print("value 2: ${_textController.text}");
      //use setState to rebuild the widget
      setState(() {
        TextFilter=_textController.text;
        if(TextFilter.trim().length>0){
          LocListAValuePropertyForAll =  LocListAValuePropertyForAll.where(
                  (element)   =>
                  (
                      element.AValueDescp.toString().trim().toLowerCase() +
                      element.AValueDescpAr.toString().trim()
                      // +  element.AValueDescpKr.toString().trim()
                  ).toString().contains(TextFilter.trim().toLowerCase())).toList();
        }else{
          LocListAValuePropertyForAll = widget.MapListAValuePropertyForAll[widget.textProperty] != null?widget.MapListAValuePropertyForAll[widget.textProperty]!.toList() : [] ;
        }

      });
    });
  }
  var _textController = TextEditingController();

  @override
  void dispose() {
    // Clean up the controller when the Widget is disposed
    _textController.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {
    return
      Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _textController,
                ),
              ),
            ),
            Expanded(
              child:
              ListView.builder(
                itemCount:LocListAValuePropertyForAll.length,

                // prototypeItem: ListTile(
                //   title: Text(MapListAValuePropertyForAll[textProperty]!.first.AValueDescpAr.toString()),
                // ),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading:
                    Container(
                        alignment: Alignment.center,
                        height: 64,
                        width: 64,
                        child:

                    CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 40,
                      child:


                      CircleAvatar(
                        backgroundColor: Color(0xFF282828),
                        radius: 39,


                        // backgroundImage:

                        child:ClipOval(child:

                        LocListAValuePropertyForAll[index].AValueLogo != null ?

                        Image.network(
                          '${firebaseUploadPublicUrl(LocListAValuePropertyForAll[index].AValueLogo!['filename'].toString())}',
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
                          fit: BoxFit.scaleDown,
                          errorBuilder: (context, exception, stackTrack) => Icon(
                            Icons.error,
                            size: 32,
                          ),
                          height: 40,
                          width: 40,
                          // loadingBuilder: (context, exception, stackTrack) => CircularProgressIndicator(),
                          headers: {
                            'Content-Type': 'application/json; charset=UTF-8',
                            'x-auth-token':widget.token.toString(),
                          },



                        )
                            :
                        Image.asset("assets/juhacarimg/car.png")
                        )
                        ,
                      )

                      ,
                    )


                  )
                    ,
                    title: Text(LocListAValuePropertyForAll[index].AValueDescpAr.toString()),
                    trailing:LocListAValuePropertyForAll[index].id.toString().trim() == widget.TextAVAlue.trim()? Icon(Icons.circle,color: Colors.green,):SizedBox(),
                    onTap:(){
                      widget.onselect(LocListAValuePropertyForAll[index],widget.textProperty);
                    } ,
                  );
                },
              ),
            ),
          ],
        ),
      );

  }







  static String _displayStringForOption(AValuePropertyForAllAppModel option) =>option.AValueDescpAr.toString();



// Widget buildMainAutoCompulete(String? IdAValue,String textProperty ) {
//   //myVehicleModelFormData.MakeBrand != null? MapListAValuePropertyForAll['MakeBrand']!.firstWhere((element) => element.id.toString().trim()==myVehicleModelFormData.MakeBrand.toString().trim()).AValueDescpAr.toString() :
//   String TextAVAlue= '';
//
// }


}
