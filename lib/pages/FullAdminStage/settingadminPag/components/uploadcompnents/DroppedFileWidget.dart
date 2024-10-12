import 'package:juhacar/model/droped_file.dart';
import 'package:juhacar/provider/ViewEditAvatar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DroppedFileWidget extends StatelessWidget {
  final DroppedFile? file;
  const DroppedFileWidget({Key? key,required this.file}) : super(key: key);

  cancelandback(context){
    final provider = Provider.of<ViewEditAvatarProvider>(context,listen: false);
    provider.setVieweditFlage(false);
  }
  @override
  Widget build(BuildContext context) =>
      //BuildWidget();
      Column(
     mainAxisAlignment: MainAxisAlignment.start,
    children: [
      BuildWidget(),
      const SizedBox(height:10),
      Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton.icon(
            onPressed: () async {
              cancelandback(context);
            },
            label: Text('Cancel and Back '),
            icon: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 0),
              child: Icon(Icons.cancel,size:32,color: Colors.white,),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade300,
              textStyle: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
            ),
          )),
      // Padding(
      //   padding: const EdgeInsets.all(8.0),
      //   child: ElevatedButton.icon(
      //       style: ElevatedButton.styleFrom(
      //         padding: EdgeInsets.symmetric(vertical: 8,horizontal: 8),
      //         backgroundColor: Colors.red.shade300,
      //         shape: const BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(5))),
      //       ),
      //       onPressed: () async {
      //         cancelandback(context);
      //       },
      //       icon: Icon(Icons.cancel,size:32,color: Colors.white,),
      //       label: Text('Cancel and Back ')),
      // ),
      const SizedBox(height:10),
      Text('Max size 10 MB'),

      // if(file!=null)
      //   Padding(
      //     padding: const EdgeInsets.all(8.0),
      //     child: buildDetails(file!),
      //   )
    ],
  ); //BuildWidget();


  Widget BuildWidget(){
    if (file==null) return buildEmptyWidget('No File selected yet');
    return Image.network(
      file!.url,
      height: 240,
      width: 240,
      fit: BoxFit.cover,
      errorBuilder: (context,error, _)=> buildEmptyWidget('No Preview')

    );
  }

  Widget buildEmptyWidget(String s) => Container(
    height: 240,
    width: 240,
    color: Colors.blue.shade300,
    child: Center(child:
    Text(
      s,
      style: TextStyle(color: Colors.black),

    ),),
  );

  Widget buildDetails(DroppedFile file){
    final style = TextStyle(fontSize: 20);

    return Container(
      width: 100,
                   margin: EdgeInsets.only(left: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 98.0,
            child: Text(
              file.name,style: style.copyWith(fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
          SizedBox(height: 8,),
          SizedBox(
            width: 98.0,
            child: Text(
              file.mime,style: style,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
          SizedBox(height: 8,),
          SizedBox(
            width: 98.0,
            child: Text(
              file.size,style: style,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),


        ],
      ),

    );

  }

}
