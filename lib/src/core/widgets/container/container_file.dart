part of '../widgets.dart';

class ContainerFile extends ConsumerStatefulWidget {
  const ContainerFile({required this.filePath, super.key});

  final String filePath;

  @override
  ConsumerState<ContainerFile> createState() => _ContainerFileState();
}

class _ContainerFileState extends ConsumerState<ContainerFile> {
  XFile? selectedFiles;
  List<String>? acceptedTypes;

  bool isLoadingInitial = false;

  @override
  void initState() {
    super.initState();

    _handleInitialPath();
  }

  Future<void> _handleInitialPath() async {
    final path = widget.filePath;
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
    return InkWell(
      onTap: () async {
        await Utils.openFile(selectedFiles!.path);
      },
      child: Row(
        spacing: context.spaces.spacing300,
        children: [
          Assets.icons.folder.svg(),
          TextWidget(
            LocaleKeys.attachments.tr(),
            style: context.textStyles.bodyMdRegular16.copyWith(color: context.colors.textPrimary),
          ),
        ],
      ),
    );
  }
}
