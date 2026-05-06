import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/utils/currency_format.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

class QrShareCard extends StatefulWidget {
  const QrShareCard({
    required this.qrCode,
    required this.title,
    required this.targetAmount,
    this.description,
    super.key,
  });

  final String qrCode;
  final String title;
  final num targetAmount;
  final String? description;

  @override
  State<QrShareCard> createState() => _QrShareCardState();
}

class _QrShareCardState extends State<QrShareCard> {
  final GlobalKey _qrKey = GlobalKey();
  bool _sharing = false;

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final png = await _captureQr();
      if (png == null) {
        if (mounted) setState(() => _sharing = false);
        return;
      }

      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/contribution-${widget.qrCode}.png');
      await file.writeAsBytes(png);

      // Hand off to the system share sheet but DON'T await its dismissal —
      // on Android the future can stall indefinitely if the sheet is closed
      // unexpectedly, leaving the button stuck in loading.
      unawaited(
        Share.shareXFiles(
          [XFile(file.path, mimeType: 'image/png')],
          text: _composeMessage(),
          subject: widget.title,
        ),
      );
      if (mounted) setState(() => _sharing = false);
    } catch (_) {
      if (mounted) {
        setState(() => _sharing = false);
        OperationInfoModal.showError(
          context,
          subTitle: LocaleKeys.share_failed.tr(),
        );
      }
    }
  }

  Future<Uint8List?> _captureQr() async {
    final boundary =
        _qrKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  String _composeMessage() {
    final localeCode = contextLocaleCode();
    final isAr = localeCode == 'ar';
    final amount = formatSar(widget.targetAmount, localeCode: localeCode);
    final desc = (widget.description ?? '').trim();

    if (isAr) {
      return [
        '🤝 ساعِدنا في "${widget.title}"',
        if (desc.isNotEmpty) desc,
        '💰 الهدف: $amount',
        '📷 افتح تطبيق "الدعم" وامسح الرمز للمساهمة.',
      ].join('\n\n');
    }
    return [
      '🤝 Help with "${widget.title}"',
      if (desc.isNotEmpty) desc,
      '💰 Target: $amount',
      '📷 Open the Support app and scan the QR to contribute.',
    ].join('\n\n');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.all(context.corners.lg),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(
                Icons.qr_code_2_rounded,
                color: context.colors.grey800,
                size: 22.h,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: TextWidget(
                  LocaleKeys.qr_share_title.tr(),
                  style: context.textStyles.bodyMdMedium14.copyWith(
                    color: context.colors.grey900,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          TextWidget(
            LocaleKeys.qr_share_hint.tr(),
            style: context.textStyles.bodySmRegular12.copyWith(
              color: context.colors.grey700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          RepaintBoundary(
            key: _qrKey,
            child: Container(
              padding: EdgeInsetsDirectional.all(16.w),
              color: Colors.white,
              child: QrImageView(
                data: widget.qrCode,
                version: QrVersions.auto,
                size: 200.r,
                backgroundColor: Colors.white,
                eyeStyle: QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: context.colors.primary700,
                ),
                dataModuleStyle: QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: context.colors.primary800,
                ),
              ),
            ),
          ),
          SizedBox(height: 12.h),
          ButtonPrimaryWidget(
            onPressed: _sharing ? null : _share,
            isLoading: _sharing,
            label: LocaleKeys.share_qr.tr(),
            prefixIcon: Icon(
              Icons.share_rounded,
              color: context.colors.white,
              size: 20.h,
            ),
          ),
        ],
      ),
    );
  }
}
