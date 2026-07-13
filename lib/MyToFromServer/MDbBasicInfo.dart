import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:juhacar/constants/firebase_schema.dart';
import 'package:juhacar/constants/utils.dart';
import 'package:juhacar/model/generateMOd/searchDynModel.dart';
import 'package:path/path.dart' as p;

class MDbBasicInfoFun {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  String _collection(String name) => mapCollectionName(name);

  String _normalizeUploadFilename(String filename) {
    final f = filename.trim().replaceAll('\\', '/');
    if (f.isEmpty) return f;
    if (f.startsWith('uploads/')) return f;
    if (f.contains('/')) return 'uploads/$f';
    return 'uploads/cars_ads/$f';
  }

  String _thumbnailFilename(String normalizedFilename) {
    final clean = normalizedFilename.replaceAll('\\', '/');
    final dir = p.dirname(clean);
    final base = p.basename(clean);
    if (dir == '.' || dir.isEmpty) {
      return 'uploads/thumbnail_$base';
    }
    return '$dir/thumbnail_$base';
  }

  void _rewriteFilenames(dynamic node, Map<String, String> replaceMap) {
    if (replaceMap.isEmpty) return;
    if (node is Map<String, dynamic>) {
      node.forEach((key, value) {
        if (key == 'filename' && value is String) {
          final replacement = replaceMap[value];
          if (replacement != null && replacement.isNotEmpty) {
            node[key] = replacement;
          }
        } else {
          _rewriteFilenames(value, replaceMap);
        }
      });
    } else if (node is List) {
      for (final item in node) {
        _rewriteFilenames(item, replaceMap);
      }
    }
  }

  Future<String> _uploadBase64ToStorage({
    required String base64Data,
    required String normalizedFilename,
    required String mime,
  }) async {
    final clean = base64Data.trim();
    if (clean.isEmpty || normalizedFilename.trim().isEmpty) return '';
    final bytes = base64Decode(clean);
    final ref = _storage.ref().child(normalizedFilename);
    await ref.putData(
      Uint8List.fromList(bytes),
      SettableMetadata(contentType: mime.isEmpty ? 'application/octet-stream' : mime),
    );
    return normalizedFilename;
  }

  Future<Map<String, String>> _normalizeAndUploadImagePayloads(
      List<Map<String, dynamic>> listimage) async {
    final replaceMap = <String, String>{};
    for (final image in listimage) {
      final rawFilename = (image['filename'] ?? '').toString().trim();
      final mime = (image['mime'] ?? 'application/octet-stream').toString();
      final mainB64 = (image['blop'] ?? '').toString();
      final thumbB64 = (image['blopthumbnail'] ?? '').toString();
      if (rawFilename.isEmpty) continue;
      final normalizedFilename = _normalizeUploadFilename(rawFilename);
      replaceMap[rawFilename] = normalizedFilename;
      image['filename'] = normalizedFilename;

      // Upload original media binary.
      await _uploadBase64ToStorage(
        base64Data: mainB64,
        normalizedFilename: normalizedFilename,
        mime: mime,
      );

      // Upload thumbnail in same folder with a clear prefix.
      if (thumbB64.trim().isNotEmpty) {
        await _uploadBase64ToStorage(
          base64Data: thumbB64,
          normalizedFilename: _thumbnailFilename(normalizedFilename),
          mime: mime,
        );
      }
    }
    return replaceMap;
  }

  Future<String> addAnyDocFun(String collection, Map<String, dynamic> doc,
      String token, List<Map<String, dynamic>> listimage, BuildContext context,
      [int showmsg = 1]) async {
    try {
      if (listimage.isNotEmpty) {
        final replaceMap = await _normalizeAndUploadImagePayloads(listimage);
        _rewriteFilenames(doc, replaceMap);
      }
      final ref = _firestore.collection(_collection(collection)).doc();
      doc['id'] ??= ref.id;
      await ref.set(doc, SetOptions(merge: true));
      if (showmsg == 1) showSnackBar(context, 'Doc Added Successfully!');
      return ref.id;
    } catch (e) {
      showSnackBar(context, e.toString());
      return '';
    }
  }
  Future<String> addAnyDocForFeadBackFun(
      String collection,
      Map<String, dynamic> doc,
      String token,
      List<Map<String, dynamic>> listimage,
      BuildContext context,
      [int showmsg = 1]) async {
    return addAnyDocFun(collection, doc, token, listimage, context, showmsg);
  }


  Future<String> addAnyDocWithRetFun(
      String collection,
      Map<String, dynamic> doc,
      String token,
      List<Map<String, dynamic>> listimage,
      BuildContext context,
      [int showmsg = 1,
      String otherId = '',
      Map<String, dynamic>? otherDoc = null]) async {
    return addAnyDocFun(collection, doc, token, listimage, context, showmsg);
  }
  Future<Map<String, dynamic>> addAnyDocWithRetObjFun(
      String collection,
      Map<String, dynamic> doc,
      String token,
      List<Map<String, dynamic>> listimage,
      BuildContext context,
      [int showmsg = 1]) async {
    final id =
        await addAnyDocFun(collection, doc, token, listimage, context, showmsg);
    if (id.isEmpty) return {};

    // Return the full persisted document shape (not only id),
    // so callers can build real models from Firebase data directly.
    final ret = Map<String, dynamic>.from(doc);
    ret['id'] = id;
    return ret;
  }
//addAnydocwithMany
  Future<bool> addAnyDocMAnyFun(String collection, List<Map<String, dynamic>> docs,
      String token, BuildContext context) async {
    try {
      final batch = _firestore.batch();
      for (final doc in docs) {
        final ref = _firestore.collection(_collection(collection)).doc();
        doc['id'] ??= ref.id;
        batch.set(ref, doc, SetOptions(merge: true));
      }
      await batch.commit();
      showSnackBar(context, 'Docs Added Successfully!');
      return true;
    } catch (_) {
      return false;
    }
  }


  Future<String> addDocImageFun(
      String collection, Map<String, dynamic> doc, String token, BuildContext context) async {
    return addAnyDocFun(collection, doc, token, const [], context);
  }
  //List<Map<String,dynamic>> listimage
  Future<bool> deleteDocFun(String collection, String id, String token,
      List<String> listimage, BuildContext context,
      [int showmsg = 1, String otherId = '', Map<String, dynamic>? otherDoc = null]) async {
    try {
      await _firestore.collection(_collection(collection)).doc(id).delete();
      if (showmsg == 1) showSnackBar(context, 'Doc deleted Successfully!');
      return true;
    } catch (_) {
      return false;
    }
  }
  Future<bool> deleteConditionFun(
      String collection,
      String id,
      String token,
      List<String> listimage,
      List<SearchDynModel> searchExpr,
      int page,
      int limite,
      String sort,
      [int showmsg = 1, String otherId = '', Map<String, dynamic>? otherDoc = null]) async {
    try {
      Query<Map<String, dynamic>> query = _firestore.collection(_collection(collection));
      for (final expr in searchExpr) {
        if (expr.nameF != null && expr.opr1 == '=' && expr.valueF1 != null) {
          query = query.where(expr.nameF!, isEqualTo: expr.valueF1);
        }
      }
      final docs = await query.limit(limite).get();
      final batch = _firestore.batch();
      for (final d in docs.docs) {
        batch.delete(d.reference);
      }
      await batch.commit();
      return true;
    } catch (_) {
      return false;
    }
  }


  Future<bool> updateDocFun(collection, String id, doc, String token,
      BuildContext context, [int showmsg = 1]) async {
    try {
      await _firestore.collection(_collection(collection)).doc(id).set(
        Map<String, dynamic>.from(doc),
        SetOptions(merge: true),
      );
      if (showmsg == 1) showSnackBar(context, 'Doc Update Successfully!');
      return true;
    } catch (_) {
      return false;
    }
  }


  /*
  {"id": "", "Index": 1, "Title": "تاهو ناعو", "CoreId": "", "Repeat": 0, "UserId": "725e8db1-a81a-4bd6-b619-2f8e3268348c", "isCopy": 0, "StoreId": "e7a62574-377a-4d7b-837f-5da0c8481217", "UserImg": {"id": "", "mime": "", "Index": 0, "filename": "", "filesize": 0, "filetypa": ""}, "UserName": "", "MediaPath": {"id": "", "mime": "video/quicktime", "Index": 0, "filename": "5AGnJK3L0dimage_picker_178E501C-5A83-4BD9-B140-41169C55446E-4591-00000684E098967Atrim.DC3A69DC-F8B2-4CE6-9FC3-B2BB4D36EFC3.MOV", "filesize": 4613633, "filetypa": "video"}, "MediaType": "Video", "StoreName": "", "sizeMedia": 4613633, "DateReleas": "2024-06-01T03:43:05.354874", "DateUpload": "2024-06-01T03:43:05.354873", "ViewerType": "Video", "widthMedia": 1280, "DateExpired": "2024-06-01T03:43:05.354874", "Description": "", "Number_Like": 0, "Status_Show": "Offline", "aspectRatio": 1.893491124260355, "heightMedia": 676, "Number_Views": 0, "StroeLogoImg": {"id": "", "mime": "", "Index": 0, "filename": "", "filesize": 0, "filetypa": ""}, "durationMedia": 0}
   */
  //collection, id, fieldElement, fieldObject, listimage
  Future<bool> addElementsToDocFun(String collection, String id, String fieldElement,
      Map<String, dynamic> fieldObject, String token, List<Map<String, dynamic>> listimage,
      BuildContext context, [int showmsg = 1]) async {

    //collection, id, fieldElement, fieldObject, listimage
    try {
      if (listimage.isNotEmpty) {
        final replaceMap = await _normalizeAndUploadImagePayloads(listimage);
        _rewriteFilenames(fieldObject, replaceMap);
      }
      await _firestore.collection(_collection(collection)).doc(id).set({
        fieldElement: FieldValue.arrayUnion([fieldObject])
      }, SetOptions(merge: true));
      if (showmsg == 1) showSnackBar(context, 'Added Elements Successfully!');
      return true;
    } catch (_) {
      return false;
    }
  }
  Future<bool> removeElementsToDocFun(
      String collection,
      String id,
      String fieldElement,
      Map<String, dynamic> fieldObject,
      String token,
      List<String> listimage,
      BuildContext context,
      [int showmsg = 1]) async {

    //collection, id, fieldElement, fieldObject, listimage
    try {
      await _firestore.collection(_collection(collection)).doc(id).set({
        fieldElement: FieldValue.arrayRemove([fieldObject])
      }, SetOptions(merge: true));
      if (showmsg == 1) showSnackBar(context, 'Remove Elements Successfully!');
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> incViewCountFun(
      collection, String id, doc, String token, BuildContext context) async {
    try {
      await _firestore.collection(_collection(collection)).doc(id).set({
        'Number_Views': FieldValue.increment(1),
      }, SetOptions(merge: true));
      return true;
    } catch (_) {
      return false;
    }
  }


  //String blop,String filename,String mime,int filesize,
  Future<bool> setReplaceOnceImageFun(
      String collection,
      String id,
      doc,
      String token,
      String field,
      Map<String, dynamic> fileSource,
      BuildContext context) async {
    try {
      final filename = (fileSource['filename'] ?? '').toString();
      final mime = (fileSource['mime'] ?? '').toString();
      final fileSize = fileSource['filesize'];
      final mainB64 = (fileSource['blop'] ?? '').toString();
      final thumbB64 = (fileSource['blopthumbnail'] ?? '').toString();
      final normalizedFilename = _normalizeUploadFilename(filename);
      if (normalizedFilename.trim().isNotEmpty && mainB64.trim().isNotEmpty) {
        await _uploadBase64ToStorage(
          base64Data: mainB64,
          normalizedFilename: normalizedFilename,
          mime: mime,
        );
        if (thumbB64.trim().isNotEmpty) {
          await _uploadBase64ToStorage(
            base64Data: thumbB64,
            normalizedFilename: _thumbnailFilename(normalizedFilename),
            mime: mime,
          );
        }
      }
      final meta = <String, dynamic>{
        'filename': normalizedFilename,
        'mime': mime,
        'filesize': fileSize,
      };
      return updateDocFun(collection, id, {field: meta}, token, context, 0);
    } catch (_) {
      return false;
    }
  }
  Future<bool> setAddListImageFun(
      String collection,
      String id,
      doc,
      String token,
      String field,
      List<Map<String, dynamic>> listimage,
      BuildContext context) async {
    try {
      if (listimage.isNotEmpty) {
        await _normalizeAndUploadImagePayloads(listimage);
      }
      await _firestore.collection(_collection(collection)).doc(id).set({
        field: FieldValue.arrayUnion(listimage),
      }, SetOptions(merge: true));
      return true;
    } catch (_) {
      return false;
    }
  }
  Future<bool> deleteOnceImageFun(
      String collection,
      String id,
      doc,
      String token,
      String field,
      Map<String, dynamic> fileSource,
      BuildContext context) async {
    return updateDocFun(collection, id, {field: {}}, token, context, 0);
  }
  Future<bool> deleteListImageInListFun(
      String collection,
      String id,
      doc,
      String token,
      String field,
      List<Map<String, dynamic>> listimage,
      BuildContext context) async {
    try {
      await _firestore.collection(_collection(collection)).doc(id).set({
        field: FieldValue.arrayRemove(listimage),
      }, SetOptions(merge: true));
      return true;
    } catch (_) {
      return false;
    }
  }
}
