// // import 'dart:io';
// import 'dart:typed_data';
//
// import 'select.dart';
//
// class TableRecordModel {
//
//   TableRecordModel(
//       [
//         this.id,
//         this.table_name,
//         this.table_content,
//         this.have_change,
//         this.datecreate,
//
//       ]);
//
//   String? id;
//   String? table_name;
//   select? table_content;
//   bool? have_change;
//   DateTime? datecreate;
//
//   File? photoF;
//   Uint8List? datatoUpload;
//   Uint8List? thumbaleDatatoUpload;
//   String? mime = '';
//   int filesize = 0;
//   bool isBusyForDelete = false;
//   int AddEditMode=1;
//   bool checkForDelete = false;
//   bool checkForUpdate = false;
//
//
//   String? AllFieldWantSearchToAdminOffice() {
//     return " ";
//   }
//   static String staticNameCollection() {
//     return 'TableRecordModel';
//   }
//
//   static String  idFN () {
//     return  'id' ;
//   }
//   static String  table_nameFN () {
//     return  'table_name' ;
//   }
//   static String  table_contentFN () {
//     return  'table_content' ;
//   }
//   static String  have_changeFN () {
//     return  'have_change' ;
//   }
//   static String  datecreateFN () {
//     return  'datecreate' ;
//   }
//
//
//
//
//
//
//   void setDynVal(String field, dynamic dynVal) {
//     switch (field) {
//
//
//       case 'id':
//         {
//           this.id = dynVal;
//           break;
//         }
//
//
//       case 'table_name':
//         {
//           this.table_name = dynVal;
//           break;
//         }
//
//
//       case 'table_content':
//         {
//           this.table_content = dynVal;
//           break;
//         }
//
//
//       case 'have_change':
//         {
//           this.have_change = dynVal;
//           break;
//         }
//
//
//       case 'datecreate':
//         {
//           this.datecreate = dynVal;
//           break;
//         }
//
//     }
//   }
//
//   dynamic getDynVal(String field) {
//     switch (field) {
//
//
//       case 'id':
//         {
//           return this.id;
//         }
//
//
//       case 'table_name':
//         {
//           return this.table_name;
//         }
//
//
//       case 'table_content':
//         {
//           return this.table_content;
//         }
//
//
//       case 'have_change':
//         {
//           return this.have_change;
//         }
//
//
//       case 'datecreate':
//         {
//           return this.datecreate;
//         }
//
//
//
//     }
//   }
//
//   String getTransEnAr(String field, String loc) {
//     switch (loc) {
//       case 'en':
//         {
//           switch (field) {
//
//
//
//             case 'id':
//               {
//                 return '';
//               }
//
//
//             case 'table_name':
//               {
//                 return '';
//               }
//
//
//             case 'table_content':
//               {
//                 return '';
//               }
//
//
//             case 'have_change':
//               {
//                 return '';
//               }
//
//
//             case 'datecreate':
//               {
//                 return '';
//               }
//
//
//             default:
//               return 'non';
//           }
//         }
//       case 'ar':
//         {
//           switch (field) {
//
//
//
//             case 'id':
//               {
//                 return '';
//               }
//
//
//             case 'table_name':
//               {
//                 return '';
//               }
//
//
//             case 'table_content':
//               {
//                 return '';
//               }
//
//
//             case 'have_change':
//               {
//                 return '';
//               }
//
//
//             case 'datecreate':
//               {
//                 return '';
//               }
//
//
//             default:
//               return 'non';
//           }
//         }
//       case 'kr':
//         {
//           switch (field) {
//
//
//
//             case 'id':
//               {
//                 return '';
//               }
//
//
//             case 'table_name':
//               {
//                 return '';
//               }
//
//
//             case 'table_content':
//               {
//                 return '';
//               }
//
//
//             case 'have_change':
//               {
//                 return '';
//               }
//
//
//             case 'datecreate':
//               {
//                 return '';
//               }
//
//
//             default:
//               return 'non';
//           }
//         }
//       default:
//         return 'non';
//     }
//   }
//
//   static List<String> staticHeaderToCSV() {
//     return [
//       'id',
//       'table_name',
//       'table_content',
//       'have_change',
//       'datecreate',
//
//     ];
//   }
//   static List<String> ListWhoFromLocal() {
//     return [
//
//
//     ];
//   }
//
//   static Map<String, dynamic> staticToJsonID() {
//     return <String, dynamic>{
//       'id': '',
//       'table_name': '',
//       'table_content':null,
//       'have_change':false,
//       'datecreate': DateTime.now().toIso8601String(),
//
//     };
//   }
//
//
//   List<dynamic> toDataToCSV() => _itemToDataToCSV(this);
//   List<dynamic> _itemToDataToCSV(TableRecordModel instance) {
//
//     Map<String,dynamic>? table_contenttmp= null;
//     try{
//       table_contenttmp = instance.table_content!.toJsonID();
//     }catch(exp){
//
//     }
//
//     return [
//       instance.id ?? '',
//       instance.table_name ?? '',
//       table_contenttmp,
//       instance.have_change ?? false,
//       instance.datecreate != null ? instance.datecreate!.toIso8601String() : '',
//
//
//     ];
//   }
//
//
//   Map<String, dynamic>  toJson ()  => _itemtoJson(this);
//   Map<String, dynamic>  _itemtoJson(TableRecordModel   instance) {
//
//     Map<String,dynamic>? table_contenttmp= null;
//     try{
//       table_contenttmp = instance.table_content!.toJsonID();
//     }catch(exp){
//
//     }
//
//     return  <String, dynamic>{
//
//       'table_name':  instance.table_name ?? '',
//       'table_content': table_contenttmp,
//       'have_change':  instance.have_change ?? false,
//       'datecreate': instance.datecreate != null ? instance.datecreate!.toIso8601String() : '',
//
//       //without id
//     };
//   }
//
//   Map<String, dynamic>  toJsonID ()  => _itemtoJsonID(this);
//   Map<String, dynamic>  _itemtoJsonID(TableRecordModel   instance) {
//
//     Map<String,dynamic>? table_contenttmp= null;
//     try{
//       table_contenttmp = instance.table_content!.toJsonID();
//     }catch(exp){
//
//     }
//
//     return  <String, dynamic>{
//       'id':  instance.id ?? '',
//       'table_name':  instance.table_name ?? '',
//       'table_content': table_contenttmp,
//       'have_change':  instance.have_change ?? false,
//       'datecreate': instance.datecreate != null ? instance.datecreate!.toIso8601String() : '',
//
//       //all
//     };
//   }
//
//   Map<String, dynamic>  toJsonWithOutImage ()  => _itemtoJsonWithOutImage(this);
//   Map<String, dynamic>  _itemtoJsonWithOutImage(TableRecordModel   instance) {
//
//     Map<String,dynamic>? table_contenttmp= null;
//     try{
//       table_contenttmp = instance.table_content!.toJsonID();
//     }catch(exp){
//
//     }
//
//     return  <String, dynamic>{
//
//       'table_name':  instance.table_name ?? '',
//       'table_content': table_contenttmp,
//       'have_change':  instance.have_change ?? false,
//       'datecreate': instance.datecreate != null ? instance.datecreate!.toIso8601String() : '',
//
//       //without upload_fields and id
//     };
//   }
//
//   Map<String, dynamic>  toJsonToUpload ()  => _itemtoJsonToUpload(this);
//   Map<String, dynamic>  _itemtoJsonToUpload(TableRecordModel   instance) {
//
//     Map<String,dynamic>? table_contenttmp= null;
//     try{
//       table_contenttmp = instance.table_content!.toJsonID();
//     }catch(exp){
//
//     }
//
//     return  <String, dynamic>{
//
//       'table_name':  instance.table_name ?? '',
//       'table_content': table_contenttmp,
//       'have_change':  instance.have_change ?? false,
//       'datecreate': instance.datecreate != null ? instance.datecreate!.toIso8601String() : '',
//
//
//       'isBusyForDelete'  : instance.isBusyForDelete ??  false ,
//     };
//   }
//
//   TableRecordModel.fromMap(Map<String, dynamic> mapData) {
//     this.id = mapData['id'] ?? '';
//     this.table_name = mapData['table_name'] ?? '';
//     this.table_content = (mapData['table_content'] != null  && mapData['table_content'] !='')?select.fromMap(mapData['table_content']): select.fromMap(select.staticToJsonID()) ;
//     this.have_change = mapData['have_change'] ?? false;
//     this.datecreate = mapData['datecreate'] == null ? null : DateTime.parse(mapData['datecreate']);
//
//   }
//
//   TableRecordModel.fromMapID(String? did, Map<String, dynamic> mapData) {
//     this.id = did;
//     this.table_name = mapData['table_name'] ?? '';
//     this.table_content = (mapData['table_content'] != null  && mapData['table_content'] !='')?select.fromMap(mapData['table_content']): select.fromMap(select.staticToJsonID()) ;
//     this.have_change = mapData['have_change'] ?? false;
//     this.datecreate = mapData['datecreate'] == null ? null : DateTime.parse(mapData['datecreate']);
//
//   }
//
//   TableRecordModel.fromMapFromUpload(String? did, Map<String, dynamic> mapData) {
//
//     this.id = did;
//     this.table_name = mapData['table_name'] ?? '';
//     this.table_content = (mapData['table_content'] != null  && mapData['table_content'] !='')?select.fromMap(mapData['table_content']): select.fromMap(select.staticToJsonID()) ;
//     this.have_change = mapData['have_change'] ?? false;
//     this.datecreate = mapData['datecreate'] == null ? null : DateTime.parse(mapData['datecreate']);
//
//     this.datatoUpload  = mapData['datatoUpload'] ;
//     this.thumbaleDatatoUpload  = mapData['thumbaleDatatoUpload'] ;
//
//
//   }
// }
//