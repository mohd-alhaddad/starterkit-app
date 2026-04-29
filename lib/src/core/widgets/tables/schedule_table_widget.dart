part of '../widgets.dart';

class ScheduleTableWidget extends StatefulWidget {

  const ScheduleTableWidget({
    required this.headerTitles, required this.rows, super.key,
  });
  /// Pass a list of column titles (header)
  final List<String> headerTitles;

  /// Pass a list of rows, where each row is a list of column values
  final List<List<String>> rows;

  @override
  State<ScheduleTableWidget> createState() => _ScheduleTableWidgetState();
}

class _ScheduleTableWidgetState extends State<ScheduleTableWidget> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // Arabic layout
      child: Column(
        spacing: context.spaces.spacing200,
        children: [
          // ---- HEADER ----
          buildRow(values: widget.headerTitles, isHeader: true),

          // ---- DATA ROWS ----
          ...widget.rows.map((rowValues) => buildRow(values: rowValues)),
        ],
      ),
    );
  }

  Widget buildRow({required List<String> values, bool isHeader = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: isHeader ? context.colors.grey50 : context.colors.white,
        borderRadius: BorderRadius.all(context.corners.sm),
        border: Border.all(color: context.colors.grey100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: values
            .map(
              (text) => Expanded(
                child: Center(
                  child: TextWidget(
                    text,
                    style: context.textStyles.bodyMdMedium14.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
