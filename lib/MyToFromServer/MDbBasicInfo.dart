import 'dart:async';
import 'package:juhacar/SocketServices/socket.dart';
import 'package:juhacar/constants/error_handling.dart';
import 'package:juhacar/constants/global_variables.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:http/http.dart' as http;
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';
import 'package:juhacar/model/juhacarModels/CoreReactUserModel.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'dart:convert';
import 'package:flutter/material.dart'; 
var uuid = Uuid();
class MDbBasicInfoFun {

/*
addAnyDoc
deleteDoc
updateDoc
setReplaceOnceImage
setAddListImage
deleteOnceImage
deleteListImageInList
 */
   //String blop,String filename,String mime,
  //addAnyDocWithRet
  Future<String> addAnyDocFun(String collection, Map<String,dynamic> doc,String token,List<Map<String,dynamic>> listimage, BuildContext context,[int showmsg=1]) async {

    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    String id='';
    String colData = jsonEncode({'collection':collection,'doc':doc,'listimage':listimage});
    http.Response res = await http.post(
      Uri.parse(addAnyDoc),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        if(showmsg==1)
          showSnackBar(context, 'Doc Added Successfully!');

      },
    );
    // if(res.statusCode==200){
    //   final data = jsonDecode(res.body);
    //   final  socketService = Provider.of<SocketService>(context, listen: false);
    //   id = data['id'];
    //   socketService.socket.emit('managedata',
    //       //collection,doc,id,typeAct,typeOpj,sender
    //       {
    //         'collection': collection,
    //         'doc': doc, // Doc Id
    //         'id':id, // Room Id
    //         'typeAct': 'Add',
    //         'typeOpj': collection,
    //         'sender':token,
    //       }
    //   );
    //   return id;
    // }else{
    //   return '';
    // }
    return res.statusCode.toString();
  }
  Future<String> addAnyDocForFeadBackFun(String collection, Map<String,dynamic> doc,String token,List<Map<String,dynamic>> listimage, BuildContext context,[int showmsg=1]) async {

    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    String id='';
    String colData = jsonEncode({'collection':collection,'doc':doc,'listimage':listimage});
    http.Response res = await http.post(
      Uri.parse(addAnyDoc),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    // httpErrorHandle(
    //   response: res,
    //   context: context,
    //   onSuccess: () {
    //     if(showmsg==1)
    //       showSnackBar(context, 'Doc Added Successfully!');
    //
    //   },
    // );
    // if(res.statusCode==200){
    //   final data = jsonDecode(res.body);
    //   final  socketService = Provider.of<SocketService>(context, listen: false);
    //   id = data['id'];
    //   socketService.socket.emit('managedata',
    //       //collection,doc,id,typeAct,typeOpj,sender
    //       {
    //         'collection': collection,
    //         'doc': doc, // Doc Id
    //         'id':id, // Room Id
    //         'typeAct': 'Add',
    //         'typeOpj': collection,
    //         'sender':token,
    //       }
    //   );
    //   return id;
    // }else{
    //   return '';
    // }
    return res.statusCode.toString();
  }


  Future<String> addAnyDocWithRetFun(String collection, Map<String,dynamic> doc,String token,List<Map<String,dynamic>> listimage, BuildContext context,[int showmsg=1,String otherId='',Map<String,dynamic>? otherDoc=null]) async {

    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    String id='';
    String colData = jsonEncode({'collection':collection,'doc':doc,'listimage':listimage});
    http.Response res = await http.post(
      Uri.parse(addAnyDocWithRet),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        if(showmsg==1)
        showSnackBar(context, 'Doc Added Successfully!');

      },
    );
    if(res.statusCode==200){
      final data = jsonDecode(res.body);
      // final  socketService = Provider.of<SocketService>(context, listen: false);
      id = data['id'];
      if(CoreReactUserModel.staticNameCollection()==collection){
        final  socketService = Provider.of<SocketService>(context, listen: false);
        print('minuse like');
        socketService.socket.emit('updateCoreForAll',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection':CoreMainModel.staticNameCollection(),
              'DateUpdate': DateTime.now().toIso8601String(),
              'doc': otherDoc, // Doc Id
              'id': otherId, // Room Id
              'typeAct': 'update',
              'typeOpj': CoreMainModel.staticNameCollection(),
              'sender':token,
            }
        );
      }
      return id;
    }else{
      return '';
    }

  }
  Future<Map<String,dynamic>> addAnyDocWithRetObjFun(String collection, Map<String,dynamic> doc,String token,List<Map<String,dynamic>> listimage, BuildContext context,[int showmsg=1]) async {

    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    Map<String,dynamic> objRet = {'id':''};
    String colData = jsonEncode({'collection':collection,'doc':doc,'listimage':listimage});
    http.Response res = await http.post(
      Uri.parse(addAnyDocWithRet),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        if(showmsg==1)
          showSnackBar(context, 'Doc Added Successfully!');

      },
    );
    if(res.statusCode==200){
      final data = jsonDecode(res.body);
      print('ret obj');
      print(data);
      // final  socketService = Provider.of<SocketService>(context, listen: false);
      objRet = data;
      // socketService.socket.emit('managedata',
      //     //collection,doc,id,typeAct,typeOpj,sender
      //     {
      //       'collection': collection,
      //       'doc': doc, // Doc Id
      //       'id':id, // Room Id
      //       'typeAct': 'Add',
      //       'typeOpj': collection,
      //       'sender':token,
      //     }
      // );
      return objRet;
    }else{
      return objRet;
    }

  }
//addAnydocwithMany
  Future<bool> addAnyDocMAnyFun(String collection, List<Map<String,dynamic>> docs,String token,  BuildContext context) async {

    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    try{

      String colData = jsonEncode({'collection':collection,'docs':docs });
      http.Response res = await http.post(
        Uri.parse(addAnydocwithMany),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );

      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'Docs Added Successfully!');

        },
      );
      if(res.statusCode==200){
        // final data = jsonDecode(res.body);
        // // final  socketService = Provider.of<SocketService>(context, listen: false);
        // // id = data['id'];
        // // socketService.socket.emit('managedata',
        // //     //collection,doc,id,typeAct,typeOpj,sender
        // //     {
        // //       'collection': collection,
        // //       'doc': doc, // Doc Id
        // //       'id':id, // Room Id
        // //       'typeAct': 'Add',
        // //       'typeOpj': collection,
        // //       'sender':token,
        // //     }
        // // );
        return true;
      }else{
        return false;
      }

    }catch(exp){
      return false;
    }



  }


  Future<String> addDocImageFun(
      String collection,
      Map<String,dynamic> doc,
      String token,
      BuildContext context
      ) async {

    print('addDocImageFun');
    //'blop':blop,'filename':filename,'mime':mime,filesize:filesize
    String id='';
    String colData = jsonEncode({'collection':collection,'doc':doc});

    http.Response res = await http.post(
      Uri.parse(addDocImage),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'x-auth-token': token,
      },
      body: colData,
    );
    print('Doc Added Successfully!');
    print(res.statusCode);

    httpErrorHandle(
      response: res,
      context: context,
      onSuccess: () {
        showSnackBar(context, 'Doc Added Successfully!');

      },
    );

    if(res.statusCode==200){
      final data = jsonDecode(res.body);
      final  socketService = Provider.of<SocketService>(context, listen: false);
      id = data['id'];
      print('id');
      print(id);
      socketService.socket.emit('managedata',
          //collection,doc,id,typeAct,typeOpj,sender
          {
            'collection': collection,
            'doc': doc, // Doc Id
            'id':id, // Room Id
            'typeAct': 'Add',
            'typeOpj': collection,
            'sender':token,
          }
      );
      return id;
    }else{
      return '';
    }

  }
  //List<Map<String,dynamic>> listimage
  Future<bool> deleteDocFun(String collection, String id,String token,List<String> listimage,BuildContext context,[int showmsg=1,String otherId='',Map<String,dynamic>? otherDoc=null]) async{

    bool itsdel=false;
    try{
      print('DeleteDoc');
      print(id);
      print(collection);
      http.Response res = await http.post(
        Uri.parse(deleteDoc),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          'collection':collection,
          'id':id,
          'listimage':listimage
        }),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          if(showmsg==1)
            showSnackBar(context, 'Doc deleted Successfully!');
          // Navigator.pop(context);
        },
      );
      if(res.statusCode==200){
        itsdel=true;
        if(CoreReactUserModel.staticNameCollection()==collection){
          final  socketService = Provider.of<SocketService>(context, listen: false);
          print('minuse like');
          socketService.socket.emit('updateCoreForAll',
              //collection,doc,id,typeAct,typeOpj,sender
              {
                'collection':CoreMainModel.staticNameCollection(),
                'DateUpdate': DateTime.now().toIso8601String(),
                'doc': otherDoc, // Doc Id
                'id': otherId, // Room Id
                'typeAct': 'update',
                'typeOpj': CoreMainModel.staticNameCollection(),
                'sender':token,
              }
          );
        }

      }else{
        itsdel=false;
      }


    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }
  Future<bool> deleteConditionFun(String collection, String id,String token,List<String> listimage,List<SearchDynModel>  searchExpr,int page ,int limite,String sort, [int showmsg=1,String otherId='',Map<String,dynamic>? otherDoc=null]) async{
//collection, id, listimage, searchExpr
    bool itsdel=false;
    try{
      print('deleteConditionFun');

      http.Response res = await http.post(
        Uri.parse(deleteCondition),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode({
          'collection':collection,
          'id':id,
          'listimage':listimage,
          'searchExpr':searchExpr,
          "page":page*limite,
          "limit":limite,
            "sort":sort,
        }),
      );

      print('res.statusCode of delete condition');
      print(res.statusCode);



    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }


  Future<bool> updateDocFun(collection,String  id, doc,String token,BuildContext context,[int showmsg=1]) async {

     try{
       String colData = jsonEncode({'collection':collection,'doc':doc,'id':id});
       http.Response res = await http.post(
         Uri.parse(updateDoc),
         headers: {
           'Content-Type': 'application/json; charset=UTF-8',
           'x-auth-token': token,
         },
         body: colData,
       );


       httpErrorHandle(
         response: res,
         context: context,
         onSuccess: () {
           if(showmsg==1)
            showSnackBar(context, 'Doc Update Successfully!');
           // Navigator.pop(context);
         },
       );
       if(res.statusCode==200){
         final data = jsonDecode(res.body);
         print(res.body);

         if(collection==CoreMainModel.staticNameCollection()){
           final  socketService = Provider.of<SocketService>(context, listen: false);
           print('update');
           socketService.socket.emit('updateCoreForAll',
               //collection,doc,id,typeAct,typeOpj,sender
               {
                 'collection':collection,
                 'DateUpdate': DateTime.now().toIso8601String(),
                 'doc': doc, // Doc Id
                 'id': id, // Room Id
                 'typeAct': 'update',
                 'typeOpj': collection,
                 'sender':token,
               }
           );
         }

         return true;
       }else{
         return false;
       }
     }catch(exp){
       
       return false;
     }
 
  }


  /*
  {"id": "", "Index": 1, "Title": "تاهو ناعو", "CoreId": "", "Repeat": 0, "UserId": "725e8db1-a81a-4bd6-b619-2f8e3268348c", "isCopy": 0, "StoreId": "e7a62574-377a-4d7b-837f-5da0c8481217", "UserImg": {"id": "", "mime": "", "Index": 0, "filename": "", "filesize": 0, "filetypa": ""}, "UserName": "", "MediaPath": {"id": "", "mime": "video/quicktime", "Index": 0, "filename": "5AGnJK3L0dimage_picker_178E501C-5A83-4BD9-B140-41169C55446E-4591-00000684E098967Atrim.DC3A69DC-F8B2-4CE6-9FC3-B2BB4D36EFC3.MOV", "filesize": 4613633, "filetypa": "video"}, "MediaType": "Video", "StoreName": "", "sizeMedia": 4613633, "DateReleas": "2024-06-01T03:43:05.354874", "DateUpload": "2024-06-01T03:43:05.354873", "ViewerType": "Video", "widthMedia": 1280, "DateExpired": "2024-06-01T03:43:05.354874", "Description": "", "Number_Like": 0, "Status_Show": "Offline", "aspectRatio": 1.893491124260355, "heightMedia": 676, "Number_Views": 0, "StroeLogoImg": {"id": "", "mime": "", "Index": 0, "filename": "", "filesize": 0, "filetypa": ""}, "durationMedia": 0}
   */
  //collection, id, fieldElement, fieldObject, listimage
  Future<bool> addElementsToDocFun(String collection, String id,String fieldElement,Map<String,dynamic> fieldObject,String token,List<Map<String,dynamic>> listimage, BuildContext context,[int showmsg=1]) async {

    //collection, id, fieldElement, fieldObject, listimage
    bool itsdel=false;
    try{
      print('Add element');
      print(id);
      http.Response res = await http.post(
        Uri.parse(QueryAddElements),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode(
            {
              'collection'   : collection,
              'id'           : id,
              'fieldElement' : fieldElement,
              'fieldObject'  : fieldObject,
              'listimage'    : listimage
            }
        ),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          if(showmsg==1)
            showSnackBar(context, 'Added Elements Successfully!');

        },
      );
      if(res.statusCode==200){
        itsdel=true;
        // final  socketService = Provider.of<SocketService>(context, listen: false);
        // socketService.socket.emit('managedata',
        //     //collection,doc,id,typeAct,typeOpj,sender
        //     {
        //       'collection': collection,
        //       'doc': collection, // Doc Id
        //       'id': id, // Room Id
        //       'typeAct': 'delete',
        //       'typeOpj':collection,
        //       'sender': token,
        //     }
        // );

      }else{
        itsdel=false;
      }


    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }
  Future<bool> removeElementsToDocFun(String collection, String id,String fieldElement,Map<String,dynamic> fieldObject,String token,List<String> listimage,BuildContext context,[int showmsg=1]) async{

    //collection, id, fieldElement, fieldObject, listimage
    bool itsdel=false;
    try{
      print('DeleteDoc');
      print(id);
      http.Response res = await http.post(
        Uri.parse(QueryRemoveElements),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode(
            {
            'collection'   : collection,
            'id'           : id,
            'fieldElement' : fieldElement,
            'fieldObject'  : fieldObject,
            'listimage'    : listimage
            }
            ),
      );
      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
            if(showmsg==1)
            showSnackBar(context, 'Remove Elements Successfully!');

        },
      );
      if(res.statusCode==200){
        itsdel=true;
        // final  socketService = Provider.of<SocketService>(context, listen: false);
        // socketService.socket.emit('managedata',
        //     //collection,doc,id,typeAct,typeOpj,sender
        //     {
        //       'collection': collection,
        //       'doc': collection, // Doc Id
        //       'id': id, // Room Id
        //       'typeAct': 'delete',
        //       'typeOpj':collection,
        //       'sender': token,
        //     }
        // );

      }else{
        itsdel=false;
      }


    }catch(exp){
      print(exp.toString());
      itsdel=false;
    }
    return itsdel;
  }

  Future<bool> incViewCountFun(collection,String  id, doc,String token,BuildContext context) async {

    try{
      String colData = jsonEncode({'collection':collection,'doc':doc,'id':id});
      http.Response res = await http.post(
        Uri.parse(incViewCount),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );


      httpErrorHandle(
        response: res,
        context: context,
        onSuccess: () {
          showSnackBar(context, 'Doc Update Successfully!');
          // Navigator.pop(context);
        },
      );
      if(res.statusCode==200){
        print(res.body);
        final data = jsonDecode(res.body);

        final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('managedata',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection':collection,
              'doc': doc, // Doc Id
              'id': id, // Room Id
              'typeAct': 'update',
              'typeOpj': collection,
              'sender':token,
            }
        );
        return true;
      }else{
        return false;
      }
    }catch(exp){

      return false;
    }

  }


  //String blop,String filename,String mime,int filesize,
  Future<bool> setReplaceOnceImageFun(  String collection,String  id, doc,String token,String field,Map<String,dynamic> fileSource,BuildContext context) async {

   try{

     /*
        const {collection,id,doc,field,fileSource} =  req.body;

        const {blop,filename,mime,filesize} =   fileSource;
        'blop':blop,'filename':filename,'mime':mime,'filesize':filesize
      */
     print('0011a');//f7b79258-7291-469b-bc02-27b8ac9205ed
     String colData = jsonEncode({'collection':collection,'id':id,'doc':doc,'field':field,'fileSource':fileSource});
     print('0012');
     http.Response res = await http.post(
       Uri.parse(setReplaceOnceImage),
       headers: {
         'Content-Type': 'application/json; charset=UTF-8',
         'x-auth-token': token,
       },
       body: colData,
     );
     if(res.statusCode==200){
       final data = jsonDecode(res.body);
        print('doc return ');
        print(doc[field]);




       // final  socketService = Provider.of<SocketService>(context, listen: false);
       // socketService.socket.emit('managedata',
       //     //collection,doc,id,typeAct,typeOpj,sender
       //     {
       //       'collection': collection,
       //       'doc': doc, // Doc Id
       //       'id': id, // Room Id
       //       'typeAct': 'update',
       //       'typeOpj': collection,
       //       'sender':token,
       //     }
       // );
       return true;
     }else{
       return false;
     }
   }catch(exp){
     print(exp.toString());
     return false;
   }
  
    
  }
  Future<bool> setAddListImageFun(      String collection,String  id, doc,String token,String field,List<Map<String,dynamic>> listimage,BuildContext context) async {


    try{

      String colData = jsonEncode({'collection':collection,'id':id,'doc':doc,'field':field,'listimage':listimage});
      http.Response res = await http.post(
        Uri.parse(setReplaceOnceImage),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );
      if(res.statusCode==200){
        final data = jsonDecode(res.body);

        final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('managedata',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection': collection,
              'doc': doc, // Doc Id
              'id': id, // Room Id
              'typeAct': 'update',
              'typeOpj': collection,
              'sender':token,
            }
        );
        return true;
      }else{
        return false;
      }
    }catch(exp){

      return false;
    }
  }
  Future<bool> deleteOnceImageFun(      String collection,String  id, doc,String token,String field,Map<String,dynamic> fileSource,BuildContext context) async {


    try{

      String colData = jsonEncode({'collection':collection,'id':id,'doc':doc,'field':field,'fileSource':fileSource});
      http.Response res = await http.post(
        Uri.parse(setReplaceOnceImage),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );
      if(res.statusCode==200){
        final data = jsonDecode(res.body);

        final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('managedata',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection': collection,
              'doc': doc, // Doc Id
              'id': id, // Room Id
              'typeAct': 'update',
              'typeOpj': collection,
              'sender':token,
            }
        );
        return true;
      }else{
        return false;
      }
    }catch(exp){

      return false;
    }
  }
  Future<bool> deleteListImageInListFun(String collection,String  id, doc,String token,String field,List<Map<String,dynamic>> listimage,BuildContext context) async {


    try{
      /*
        const {collection,id,doc,field,fileSource} =  req.body;

        const {blop,filename,mime,filesize} =   fileSource;
        'blop':blop,'filename':filename,'mime':mime,'filesize':filesize
      */
      String colData = jsonEncode({'collection':collection,'id':id,'doc':doc,'field':field, 'listimage':listimage});
      http.Response res = await http.post(
        Uri.parse(setReplaceOnceImage),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: colData,
      );
      if(res.statusCode==200){
        final data = jsonDecode(res.body);

        final  socketService = Provider.of<SocketService>(context, listen: false);
        socketService.socket.emit('managedata',
            //collection,doc,id,typeAct,typeOpj,sender
            {
              'collection': collection,
              'doc': doc, // Doc Id
              'id': id, // Room Id
              'typeAct': 'update',
              'typeOpj': collection,
              'sender':token,
            }
        );
        return true;
      }else{
        return false;
      }
    }catch(exp){

      return false;
    }
    
  }

 

   


}
