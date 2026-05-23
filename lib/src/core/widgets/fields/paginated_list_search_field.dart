part of '../widgets.dart';

/// Debounced search input designed to feed [PaginatedListView.searchQuery].
/// Holds its own [TextEditingController] and fires [onChanged] only after the
/// user stops typing for [debounce] ms — keeps the list from spamming the
/// API on every keystroke.
///
///   PaginatedListSearchField(onChanged: (q) => setState(() => _q = q)),
///   ...
///   PaginatedListView<Item>(
///     searchQuery: _q,
///     fetcher: (page, q) => repo.list(page: page, q: q),
///     ...
///   )
class PaginatedListSearchField extends StatefulWidget {
  const PaginatedListSearchField({
    super.key,
    required this.onChanged,
    this.hintText,
    this.debounce = const Duration(milliseconds: 350),
    this.initialValue,
  });

  final ValueChanged<String> onChanged;
  final String? hintText;
  final Duration debounce;
  final String? initialValue;

  @override
  State<PaginatedListSearchField> createState() =>
      _PaginatedListSearchFieldState();
}

class _PaginatedListSearchFieldState extends State<PaginatedListSearchField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialValue ?? '');
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _timer?.cancel();
    _timer = Timer(widget.debounce, () => widget.onChanged(value.trim()));
  }

  void _clear() {
    _controller.clear();
    _timer?.cancel();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: _onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hintText,
        filled: true,
        fillColor: context.colors.grey50,
        prefixIcon: Icon(
          Icons.search_rounded,
          color: context.colors.grey600,
          size: 20.h,
        ),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (_, value, __) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              icon: Icon(
                Icons.close_rounded,
                color: context.colors.grey600,
                size: 18.h,
              ),
              onPressed: _clear,
            );
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(context.corners.lg),
          borderSide: BorderSide(color: context.colors.grey200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(context.corners.lg),
          borderSide: BorderSide(color: context.colors.primary500),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(context.corners.lg),
          borderSide: BorderSide(color: context.colors.grey200),
        ),
        contentPadding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: 10.h,
        ),
      ),
    );
  }
}
