import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:starterkit/generated/codegen_loader.g.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';
import 'package:starterkit/src/features/contributions/data/di/di.dart';

@RoutePage()
class QrScanScreen extends ConsumerStatefulWidget {
  const QrScanScreen({super.key});

  @override
  ConsumerState<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends ConsumerState<QrScanScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  bool _loading = false;
  bool _handled = false;
  bool _permissionDenied = false;
  bool _permissionPermanentlyDenied = false;
  bool _requestingPermission = false;
  bool _scannerError = false;

  late final AnimationController _scanAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat(reverse: true);

  MobileScannerController? _scannerController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _initScanner();
    });
  }

  Future<void> _initScanner() async {
    if (_requestingPermission) return;
    if (mounted) {
      setState(() => _requestingPermission = true);
    }

    PermissionStatus status;
    try {
      // Check first — on some devices request() short-circuits when already denied
      status = await Permission.camera.status;
      if (!status.isGranted) {
        status = await Permission.camera.request();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _scannerError = true;
        _requestingPermission = false;
      });
      return;
    }

    if (!mounted) return;
    if (!status.isGranted) {
      setState(() {
        _permissionDenied = true;
        _permissionPermanentlyDenied = status.isPermanentlyDenied;
        _requestingPermission = false;
      });
      return;
    }
    try {
      final controller = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        facing: CameraFacing.back,
      );
      setState(() {
        _scannerController = controller;
        _permissionDenied = false;
        _permissionPermanentlyDenied = false;
        _scannerError = false;
        _requestingPermission = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _scannerError = true;
        _requestingPermission = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scanAnim.dispose();
    _scannerController?.dispose();
    super.dispose();
  }

  Future<void> _resolve(String code) async {
    if (code.trim().isEmpty) return;
    if (_handled) return;
    _handled = true;
    await _scannerController?.stop();
    setState(() => _loading = true);
    final repo = ref.read(contributionsRepositoryProvider);
    final either = await repo.resolveQr(code.trim());
    if (!mounted) return;
    setState(() => _loading = false);
    if (either.isRight) {
      context.replaceRoute(
        ContributionDetailRoute(contributionId: either.right.id),
      );
    } else {
      _handled = false;
      await _scannerController?.start();
      if (!mounted) return;
      OperationInfoModal.showError(context, subTitle: either.left.errorMsg);
    }
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.trim().isNotEmpty) {
        _resolve(value);
        return;
      }
    }
  }

  Future<void> _toggleTorch() async {
    try {
      await _scannerController?.toggleTorch();
    } catch (_) {/* ignore */}
  }

  Future<void> _switchCamera() async {
    try {
      await _scannerController?.switchCamera();
    } catch (_) {/* ignore */}
  }

  Future<void> _pickFromGallery() async {
    if (_handled || _loading) return;
    setState(() => _loading = true);
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked == null) {
        if (mounted) setState(() => _loading = false);
        return;
      }

      // Build a controller just for image analysis if the camera one isn't
      // available (e.g. permission denied).
      final controller = _scannerController ?? MobileScannerController();
      final result = await controller.analyzeImage(picked.path);
      if (_scannerController == null) {
        await controller.dispose();
      }

      if (!mounted) return;
      setState(() => _loading = false);

      final value = _firstNonEmptyBarcode(result?.barcodes ?? const []);
      if (value == null) {
        OperationInfoModal.showError(
          context,
          subTitle: LocaleKeys.qr_no_code_in_image.tr(),
        );
        return;
      }
      await _resolve(value);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      OperationInfoModal.showError(
        context,
        subTitle: LocaleKeys.qr_no_code_in_image.tr(),
      );
    }
  }

  String? _firstNonEmptyBarcode(List<Barcode> barcodes) {
    for (final b in barcodes) {
      final v = b.rawValue;
      if (v != null && v.trim().isNotEmpty) return v;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(LocaleKeys.scan_qr.tr()),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsetsDirectional.all(context.spaces.spacing400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildViewport(context),
              SizedBox(height: 12.h),
              if (_scannerController != null && !_permissionDenied)
                _buildCameraControls(context),
              SizedBox(height: 12.h),
              OutlinedButton.icon(
                onPressed: _loading ? null : _pickFromGallery,
                icon: Icon(Icons.image_outlined, size: 20.h),
                label: Text(LocaleKeys.qr_pick_from_gallery.tr()),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(context.corners.full),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              TextWidget(
                LocaleKeys.qr_manual_hint.tr(),
                style: context.textStyles.bodyMdRegular14.copyWith(
                  color: context.colors.grey700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              TextFieldWidget(
                controller: _controller,
                labelText: LocaleKeys.qr_code.tr(),
                prefixIcon: Icon(
                  Icons.qr_code_2_rounded,
                  color: context.colors.grey700,
                  size: 20.h,
                ),
              ),
              SizedBox(height: 12.h),
              ButtonPrimaryWidget(
                isLoading: _loading,
                onPressed: () => _resolve(_controller.text),
                label: LocaleKeys.submit.tr(),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: context.colors.white,
                  size: 20.h,
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildViewport(BuildContext context) {
    if (_permissionDenied) {
      return _buildPermissionDeniedBox(context);
    }
    final controller = _scannerController;
    if (_scannerError || controller == null) {
      return _buildPlaceholderBox(context);
    }
    Widget scanner;
    try {
      scanner = MobileScanner(
        controller: controller,
        onDetect: _onDetect,
        errorBuilder: (context, error, child) => _buildPlaceholderBox(
          context,
          message: LocaleKeys.qr_camera_unavailable.tr(),
        ),
      );
    } catch (_) {
      scanner = _buildPlaceholderBox(
        context,
        message: LocaleKeys.qr_camera_unavailable.tr(),
      );
    }
    return SizedBox(
      height: 280.h,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(child: scanner),
            AnimatedBuilder(
              animation: _scanAnim,
              builder: (context, _) {
                return Positioned(
                  top: _scanAnim.value * 240.h + 20.h,
                  left: 24.w,
                  right: 24.w,
                  child: Container(
                    height: 2.h,
                    decoration: BoxDecoration(
                      color: context.colors.primary500,
                      boxShadow: [
                        BoxShadow(
                          color: context.colors.primary500
                              .withValues(alpha: 0.6),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderBox(BuildContext context, {String? message}) {
    return Container(
      height: 280.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.grey100,
        borderRadius: BorderRadius.all(context.corners.lg),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.qr_code_2,
            size: 96.h,
            color: context.colors.grey400,
          ),
          if (message != null) ...[
            SizedBox(height: 8.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
              child: TextWidget(
                message,
                style: context.textStyles.bodySmRegular12.copyWith(
                  color: context.colors.grey700,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPermissionDeniedBox(BuildContext context) {
    final permanent = _permissionPermanentlyDenied;
    return Container(
      height: 280.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.grey100,
        borderRadius: BorderRadius.all(context.corners.lg),
      ),
      padding: EdgeInsetsDirectional.all(20.w),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.no_photography_outlined,
            size: 64.h,
            color: context.colors.grey700,
          ),
          SizedBox(height: 12.h),
          TextWidget(
            LocaleKeys.qr_permission_denied.tr(),
            style: context.textStyles.bodyMdMedium14.copyWith(
              color: context.colors.grey800,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          if (!permanent)
            ElevatedButton.icon(
              onPressed: _requestingPermission ? null : _initScanner,
              icon: _requestingPermission
                  ? SizedBox(
                      width: 16.h,
                      height: 16.h,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.colors.white,
                      ),
                    )
                  : Icon(Icons.camera_alt_outlined, size: 18.h),
              label: Text(LocaleKeys.qr_grant_permission.tr()),
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary500,
                foregroundColor: context.colors.white,
                padding: EdgeInsetsDirectional.symmetric(
                  vertical: 12.h,
                  horizontal: 18.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(context.corners.full),
                ),
              ),
            )
          else
            OutlinedButton.icon(
              onPressed: () async {
                await openAppSettings();
              },
              icon: Icon(Icons.settings_outlined, size: 18.h),
              label: Text(LocaleKeys.qr_open_settings.tr()),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsetsDirectional.symmetric(
                  vertical: 10.h,
                  horizontal: 16.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(context.corners.full),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCameraControls(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _toggleTorch,
            icon: Icon(Icons.flash_on_rounded, size: 18.h),
            label: Text(LocaleKeys.qr_torch.tr()),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(context.corners.full),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _switchCamera,
            icon: Icon(Icons.cameraswitch_outlined, size: 18.h),
            label: Text(LocaleKeys.qr_flip_camera.tr()),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(context.corners.full),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
