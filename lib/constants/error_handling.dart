import 'dart:convert';

import 'package:juhacar/constants/utils.dart';
import 'package:flutter/material.dart';

/// معالجة أخطاء طلبات REST بسيطة (رمز HTTP + نص الاستجابة).
void httpErrorHandle({
  required int statusCode,
  required String body,
  required BuildContext context,
  required VoidCallback onSuccess,
}) {
  print(statusCode);
  switch (statusCode) {
    case 200:
      onSuccess();
      break;
    case 400:
      showSnackBar(context, jsonDecode(body)['msg']);
      break;
    case 401:
      showSnackBar(context, jsonDecode(body)['msg']);
      break;
    case 500:
      showSnackBar(context, jsonDecode(body)['error']);
      break;
    default:
      showSnackBar(context, body);
  }
}
