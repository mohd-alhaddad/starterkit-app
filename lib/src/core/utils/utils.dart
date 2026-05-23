import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:starterkit_mobile/src/core/widgets/toasts/toast.dart';
import 'package:open_file/open_file.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  factory Utils() => _instance;

  Utils._();

  static final Utils _instance = Utils._();

  static void disposeKeyboard(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    FocusScope.of(context).unfocus();
  }

  static Future<void> copyToClipboard(String text) async {
    unawaited(HapticFeedback.mediumImpact());
    await Clipboard.setData(ClipboardData(text: text));
    unawaited(showToast('text_copied'));
  }

  static Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<void> openFile(String filePath) async {
    await OpenFile.open(filePath);
  }
}
