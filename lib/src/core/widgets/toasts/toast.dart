import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';

Future<bool?> showToast(String msg) async {
  if (Platform.isAndroid || Platform.isIOS || kIsWeb) {
    await Fluttertoast.showToast(
      msg: msg,
      fontAsset: 'assets/fonts/PingAR+LT-Regular.otf',
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  return true;
}
