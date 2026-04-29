part of '../widgets.dart';

class FieldFileUpload extends ConsumerStatefulWidget {
  const FieldFileUpload({
    required this.onChange,
    this.fileType = DocFileType.file,
    this.maxSize,
    this.maxFilesNum = 1,
    this.acceptedTypes,
    this.initialPath,
    super.key,
  });

  final void Function(File? file) onChange;
  final DocFileType fileType;
  final int? maxSize;
  final int maxFilesNum;
  final List<String>? acceptedTypes;
  final String? initialPath;

  @override
  ConsumerState<FieldFileUpload> createState() => _FieldFileUploadState();
}

class _FieldFileUploadState extends ConsumerState<FieldFileUpload> {
  XFile? selectedFiles;
  List<String>? acceptedTypes;

  bool isLoadingInitial = false;

  @override
  void initState() {
    super.initState();

    if (widget.acceptedTypes != null) {
      acceptedTypes = widget.acceptedTypes!.map((e) => e.contains('/') ? e.split('/').last : e).toList();
    }

    _handleInitialPath();
  }

  Future<void> _handleInitialPath() async {
    if (widget.initialPath == null) return;

    final path = widget.initialPath!;
    final isNetworkUrl = Uri.tryParse(path)?.hasScheme ?? false;
    final cacheService = ref.read(fileCacheServiceProvider);

    final cachePath = await cacheService.getCachePathIfExist(path);

    if (cachePath != null) {
      setState(() {
        selectedFiles = XFile(cachePath);
      });
      return;
    }

    if (isNetworkUrl) {
      setState(() => isLoadingInitial = true);
      try {
        final file = await cacheService.downloadFile(path);
        if (mounted) {
          setState(() {
            selectedFiles = XFile(file.path);
            isLoadingInitial = false;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() => isLoadingInitial = false);
        }
      }
    } else {
      if (await File(path).exists()) {
        setState(() {
          selectedFiles = XFile(path);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: context.spaces.spacing600,
      children: [
        InkWell(
          onTap: () async {
            final file = await pickFile(widget.fileType);

            if (!mounted) return;
            if (file != null) {
              setState(() {
                selectedFiles = file;
                widget.onChange(File(selectedFiles!.path));
              });
            }
          },
          borderRadius: BorderRadius.all(context.corners.lg),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(context.corners.lg),
              color: context.colors.fillColor,
            ),
            width: double.infinity,
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                radius: context.corners.lg,
                dashPattern: const [5, 6],
                strokeWidth: 2,
                color: context.colors.grey200,
              ),
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(vertical: context.spaces.spacing600),
                child: buildFileSelectWidget(),
              ),
            ),
          ),
        ),
        if (isLoadingInitial && widget.initialPath != null)
          ShimmerWidget(
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: context.colors.grey50,
                borderRadius: BorderRadius.all(context.corners.lg),
                border: Border.all(color: context.colors.grey200),
              ),
            ),
          )
        else if (selectedFiles != null)
          Container(
            padding: EdgeInsetsGeometry.symmetric(
              vertical: context.spaces.spacingMd,
              horizontal: context.spaces.spacingXl,
            ),
            decoration: BoxDecoration(
              color: context.colors.grey50,
              borderRadius: BorderRadius.all(context.corners.lg),
              border: Border.all(color: context.colors.grey200),
            ),
            child: Row(
              spacing: context.spaces.spacing300,
              children: [
                Assets.icons.folder.svg(),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      await Utils.openFile(selectedFiles!.path);
                    },
                    child: Column(
                      spacing: context.spaces.spacing200,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextWidget(
                          LocaleKeys.attachments.tr(),
                          style: context.textStyles.bodyMdRegular16.copyWith(color: context.colors.textPrimary),
                        ),
                        FutureBuilder(
                          future: selectedFiles!.sizeFormatted,
                          builder: (context, snapshot) {
                            return TextWidget(
                              snapshot.data ?? '',
                              style: context.textStyles.bodySmRegular12.copyWith(color: context.colors.textSecondary),
                              textDirection: TextDirection.ltr,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      selectedFiles = null;
                    });
                    widget.onChange.call(null);
                  },
                  icon: Assets.icons.trash02.svg(),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget buildFileSelectWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: context.spaces.spacing150,
      children: [
        ImageSvgAsset(Assets.icons.filePlus03.path),
        TextWidget(
          LocaleKeys.attachments.tr(),
          style: context.textStyles.bodyMdRegular16.copyWith(color: context.colors.grey900),
        ),
      ],
    );
  }

  Widget buildSelectedFileWidget(XFile selectedFile) {
    switch (widget.fileType) {
      case DocFileType.image:
        return ImageWidget(
          selectedFile.path,
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
          borderRadius: BorderRadius.all(context.corners.lg),
        );
      case DocFileType.file:
        {
          final fileExtension = FileUtil.getFileExtension(selectedFile.path);

          if ([FilesExtensionType.png, FilesExtensionType.jpg, FilesExtensionType.jpeg].contains(fileExtension)) {
            return ImageWidget(
              selectedFile.path,
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
              borderRadius: BorderRadius.all(context.corners.lg),
            );
          }
          return const SizedBox(width: double.infinity);
        }
    }
  }

  Future<XFile?> pickFile(DocFileType type) async {
    XFile? file;

    if (type == DocFileType.file) {
      final result = await FilePicker.platform.pickFiles(
        type: acceptedTypes == null ? FileType.any : FileType.custom,
        allowedExtensions: acceptedTypes,
      );

      if (result?.files.single.path != null) {
        file = XFile(result!.files.single.path!);
      }
    } else if (type == DocFileType.image) {
      final picker = ImagePicker();
      file = await picker.pickImage(source: ImageSource.gallery);
    }

    if (widget.maxSize != null) {
      final fileSize = (await file?.sizeInBytes) ?? 0;

      if (fileSize > widget.maxSize!) {
        return null;
      }
    }

    return file;
  }
}
