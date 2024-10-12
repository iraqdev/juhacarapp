import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:juhacar/constants.dart';
import 'package:juhacar/provider/ManageGenerateMod_Provider.dart';
import 'package:juhacar/styles.dart';
import 'package:provider/provider.dart';


class AbstacFetchProvider extends StatelessWidget {
  const AbstacFetchProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 900,
        width: double.infinity,
        decoration: BoxDecoration(color: Styles.defaultDarkWhiteColor),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<ManageGenerateMod_Provider>(
                  builder: (context, cart, child) {
                    return
                      Row(children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 200,
                            child: ElevatedButton(
                              child: Text('Copy Model Name'),
                              onPressed: () async {
                                // String res = StrExm(cart, cart.NameClass);
                                await Clipboard.setData(ClipboardData(text:"${cart.NameClass}"));
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 50,
                            width: 200,
                            child: ElevatedButton(
                              child: Text('Copy All'),
                              onPressed: () async {
                                String res = StrExm(cart, cart.NameClass);
                                await Clipboard.setData(
                                    ClipboardData(text:res));
                              },
                            ),
                          ),
                        ),

                      ],)
                    ;
                  }),
              Consumer<ManageGenerateMod_Provider>(
                  builder: (context, cart, child) {
                    return SelectableText.rich(
                      TextSpan(
                        children: buildFile(cart),
                      ),
                      style: TextStyle(
                          fontFamily: 'Menlo',
                          fontWeight: FontWeight.normal,
                          fontSize: 14),
                      textAlign: TextAlign.left,
                      onTap: () async => await Clipboard.setData(
                          ClipboardData(text: StrExm(cart, cart.NameClass))),

                      // print('Tapped'),
                      toolbarOptions: ToolbarOptions(copy: true, selectAll: true),
                      showCursor: true,
                      cursorWidth: 2,
                      cursorColor: Colors.black,
                      cursorRadius: Radius.circular(5),
                    );
                  })
            ],
          ),
        ));
  }

  List<TextSpan> buildFile(ManageGenerateMod_Provider cart) {
    List<TextSpan> listTS = [];

    if (cart.NameClass != '') listTS.addAll(buildImport(cart));

    return listTS;
  }

  List<TextSpan> buildImport(ManageGenerateMod_Provider cart) {

    String res = StrExm(cart,cart.NameClass);
    return [
      TextSpan(text: res, style: TextStyle(color: Colors.white)),

    ];
  }
  String  StrExm(ManageGenerateMod_Provider cart ,String modelName){

    String smallModelName = modelName.toUnderNameClass();


    bool hasUpload =false;
    String fieldLogo ="";
    String deletUpload=
    """
    """;
    cart.ListgenerateMod.forEach((element) {

      if(element.ForUpload==true){
        hasUpload =true;
        fieldLogo =   element.NameVal.toString() ;

        deletUpload+=
                      """ 
                          await FirebaseStorage.instance.refFromURL(${smallModelName}.${fieldLogo}.toString()).delete(); 
                      """;
      }

    });


    bool hasListAttach =false;
    String fieldListAttach="";
    String deleteListAttach=
                            """
                            """;

    String PutDeleteListattach=
    """
    """;


    cart.ListgenerateMod.forEach((element) {

      if(element.TypeValVaildation=="AttachesTool"){
        hasListAttach =true;
        fieldListAttach =   element.NameVal.toString() ;

        deleteListAttach+=
        """
         this._${modelName}.${fieldListAttach}!.forEach((elementUrl) async {
            try {
              await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
            } catch (exp) {}
          });
        """;





        PutDeleteListattach=
        """
         put${fieldListAttach}FromList(String elementUrl) async {
          this._${modelName}.${fieldListAttach}!.add(elementUrl);

          if (_view${modelName}AddEdit != 1) {
            BasicInfoFun _basicInfo = new BasicInfoFun();
            await _basicInfo.UpdateDBColDocDat(
                ${modelName}.staticNameCollection(),
                this._${modelName}.id,
                {'${fieldListAttach}': this._${modelName}.${fieldListAttach}!});
          }

          notifyListeners();

        }

        delete${fieldListAttach}FromList(String elementUrl) async {
          this._${modelName}.${fieldListAttach}!.removeAt(this
              ._${modelName}
              .${fieldListAttach}!
              .indexWhere((element) => element == elementUrl));

          if (_view${modelName}AddEdit != 1) {
            await FirebaseStorage.instance.refFromURL(elementUrl.toString()).delete();
            BasicInfoFun _basicInfo = new BasicInfoFun();
            await _basicInfo.UpdateDBColDocDat(
                ${modelName}.staticNameCollection(),
                this._${modelName}.id,
                 {'${fieldListAttach}': this._${modelName}.${fieldListAttach}!});
          }

          notifyListeners();
        }
        """;


      }

    });





    return """ 
 //  import 'package:juhacar/model/juhacarModels/${modelName}.dart';
 
  
//abstrac
//${modelName}ServiceStreamerList
//${modelName}ServiceStreamerOnceByHisID
//${modelName}ServiceFutureList
//${modelName}ServiceFutureListByHisID
//${modelName}ServiceStreamerListByIdParent
//${modelName}ServiceFutureListByIdParent


 

class ${modelName}ServiceFutureList extends BaseServiceFutureList<${modelName}> {
  ${modelName}ServiceFutureList() : super(${modelName}.staticNameCollection());
  ${modelName} build(final Map<String, dynamic> data) => ${modelName}.fromMap(data);
}

class ${modelName}ServiceFutureOnceByHisID extends BaseServiceFutureOnceByHisID<${modelName}> {
  ${modelName}ServiceFutureOnceByHisID() : super(${modelName}.staticNameCollection());
  ${modelName} build(final Map<String, dynamic> data) => ${modelName}.fromMap(data);
}
 
// class ${modelName}ServiceFutureListByIdParent extends BaseServiceFutureListByIdParent<${modelName}> {
//   ${modelName}ServiceFutureListByIdParent() : super(${modelName}.staticNameCollection());
//   ${modelName} build(final Map<String, dynamic> data) => ${modelName}.fromMap(data);
// }

class ${modelName}ServiceFutureListDynSerch extends BaseServiceFutureListDynSerch<${modelName}> {
  ${modelName}ServiceFutureListDynSerch() : super(${modelName}.staticNameCollection());
  ${modelName} build(final Map<String, dynamic> data) => ${modelName}.fromMap(data);
}
//BaseServiceFutureListDynNextPrev
class ${modelName}ServiceFutureListDynNextPrev extends BaseServiceFutureListDynNextPrev<${modelName}> {
  ${modelName}ServiceFutureListDynNextPrev() : super(${modelName}.staticNameCollection());
  ${modelName} build(final Map<String, dynamic> data) => ${modelName}.fromMap(data);
}  
  
  //fetch
//get${modelName}ServiceStreamerList
//get${modelName}ServiceStreamerListByHisID
//get${modelName}ServiceFutureList
//get${modelName}ServiceFutureListByHisID
//get${modelName}ServiceStreamerListByIdParent
//get${modelName}ServiceFutureListByIdParent

  

  

   Future<List<${modelName}>?> get${modelName}ServiceFutureList(
      // String token
      String token,
      [int page = 0,
      int limit = 20,
      String sort = '',
      Map<String, dynamic>? filter]) async {
    List<${modelName}>? ${modelName}Future =
        await ${modelName}ServiceFutureList()
            .find(token, page, limit, sort, filter);
    if (${modelName}Future == null) {
      return null;
    } else {
      return ${modelName}Future;
    }
  }

    Future<${modelName}?> get${modelName}ServiceFutureOnceByHisID(
      String token, String id) async {
    ${modelName}? ${modelName}Future =
        await ${modelName}ServiceFutureOnceByHisID().find(token, id);
    return ${modelName}Future;
  }


 
     Future<List<${modelName}>?>
      get${modelName}ServiceFutureListByIdParent(
          //String token,String idParentName,String idParentValue
          String token,
          [int page = 0,
          int limit = 20,
          String sort = '',
          Map<String, dynamic>? filter]) async {
    List<${modelName}>? ${modelName}Future =
        await ${modelName}ServiceFutureListByIdParent()
            .find(token, page, limit, sort, filter);
    if (${modelName}Future == null) {
      return null;
    } else {
      return ${modelName}Future;
    }
  }
  
  
    Future<Map<String, dynamic>> get${modelName}ServiceFutureListDynSerch(
      String sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ${modelName}Future =
        await ${modelName}ServiceFutureListDynSerch()
            .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return ${modelName}Future;
  }
  
   Future<Map<String, dynamic>> get${modelName}ServiceFutureListDynNextPrev(
      Map<String, dynamic> sort,
      int page,
      int limite,
      String searchText,
      List<SearchDynModel>? searchExpr,
      String token) async {
    Map<String, dynamic> ${modelName}Future =
        await ${modelName}ServiceFutureListDynNextPrev()
            .find(sort, page, limite, searchText, searchExpr, token);

    print('ok6');
    return ${modelName}Future;
  }
  
  
  
  
  
  
  //  import 'package:juhacar/model/juhacarModels/${modelName}.dart';
  
 // begin ${modelName}
 
   int _Max_${modelName} =1;
  int get Max_${modelName} => _Max_${modelName};

  setMax_${modelName}(int max){
    this._Max_${modelName}=max;
    notifyListeners();
  }

  int _view${modelName}AddEdit =0;
  int get view${modelName}AddEdit => _view${modelName}AddEdit;

  int _gridListView${modelName}=1;
  int get gridListView${modelName} => _gridListView${modelName};

  ${modelName} _${modelName} = new ${modelName}.fromMapID('', ${modelName}.staticToJsonID());
  ${modelName} get ${smallModelName} => _${modelName};

  setView${modelName}AddEdit(int v,${modelName} ${smallModelName}){
    this._view${modelName}AddEdit=v;
    this._${modelName}=${smallModelName};
    notifyListeners();
  }

  set${modelName}(${modelName} ${smallModelName}){
    this._${modelName}=${smallModelName};
    notifyListeners();
  }

  setgridListView${modelName}(int gridListView${modelName}){
    this._gridListView${modelName}=gridListView${modelName};
    notifyListeners();
  }




delete${modelName}(${modelName} ${smallModelName}) async{

  this._${modelName}=${smallModelName};
  this._${modelName}.isBusyForDelete=true;
  notifyListeners();

 
  $deleteListAttach

  $deletUpload

  await FirebaseFirestore.instance
      .collection(${modelName}.staticNameCollection())
      .doc(${smallModelName}.id)
      .delete();

  this._${modelName}= new ${modelName}.fromMapID('', ${modelName}.staticToJsonID());
  notifyListeners();
  }
  
  $PutDeleteListattach
  
  getNode${modelName}(${modelName} ${smallModelName},bool isBusyForDelete) async{
    this._${modelName}=${smallModelName};
    this._${modelName}.isBusyForDelete=isBusyForDelete;
    notifyListeners();

  }
  
   // end ${modelName}
   
   
   /*
     SearchDynModel sdm =   addToTextExpr(
                              nameF: GenerateMod.staticParintID(),
                              typeF: 'string',
                              haveRange: false,
                              opr1: '=',
                              valueF1: newValue.id.toString(),
                              opr2: '',
                              valueF2: '',
                            );
                            setState(() {
                              textExpr!.removeWhere((element) => element.nameF == GenerateMod.staticParintID());
                              textExpr!.add(sdm);
                            });
   */
  """;
  }





}
