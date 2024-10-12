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

    ],
  ); //BuildWidget();


  Widget BuildWidget(){
    if (file==null) return buildEmptyWidget('No File selected yet');
    return Image.network(
      file!.url,
      height: 124,
      width: 124,
      fit: BoxFit.cover,
      errorBuilder: (context,error, _)=> buildEmptyWidget('No Preview')

    );
  }

  Widget buildEmptyWidget(String s) => Container(
    height: 124,
    width: 124,
    color: Colors.blue.shade300,
    child: Center(child:
    Text(
      s,
      style: TextStyle(color: Colors.white,fontSize: 12),

    ),),
  );



}
