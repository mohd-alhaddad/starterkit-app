part of '../widgets.dart';

class HorizontalTableEntity {
  HorizontalTableEntity({
    required this.label,
    this.value,
    this.valueWidget,
    this.isDate = false,
  });

  final String label;
  final String? value;
  final Widget? valueWidget;
  final bool isDate;
}

class HorizontalTable extends StatefulWidget {
  const HorizontalTable({required this.entities, this.columnWidths, super.key});

  final List<HorizontalTableEntity> entities;
  final Map<int, TableColumnWidth>? columnWidths;

  @override
  State<HorizontalTable> createState() => _HorizontalTableState();
}

class _HorizontalTableState extends State<HorizontalTable> {
  @override
  Widget build(BuildContext context) {
    // 1. Force RTL layout for Arabic
    return Container(
      // 2. Outer Decoration (Border & Rounded Corners)
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      // 3. ClipRRect ensures the inner Table children don't overflow the rounded corners
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Table(
          columnWidths:
              widget.columnWidths ??
              const {
                0: FlexColumnWidth(), // The Gray Label Column
                1: FlexColumnWidth(2), // The White Value Column
              },

          border: TableBorder(
            horizontalInside: BorderSide(color: Colors.grey.shade300),
            verticalInside: BorderSide(color: Colors.grey.shade300),
          ),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,

          children: [
            ...widget.entities.map(
              (entity) => _buildTableRow(
                label: entity.label,
                value: entity.value ?? '----',
                valueWidget: entity.valueWidget,
              ),
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow({
    required String label,
    String? value,
    Widget? valueWidget,
  }) {
    return TableRow(
      decoration: BoxDecoration(color: context.colors.grey50),
      children: [
        Container(
          padding: EdgeInsetsDirectional.symmetric(
            vertical: 18.h,
          ).copyWith(start: 16.h),
          color: context.colors.grey50,
          child: TextWidget(
            label,
            style: context.textStyles.bodyMdMedium14.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),

        Container(
          padding: EdgeInsetsDirectional.symmetric(
            vertical: 18.h,
            horizontal: 16.h,
          ),
          color: Colors.white,
          alignment: AlignmentDirectional.centerStart,
          child:
              valueWidget ??
              TextWidget(
                value,
                style: context.textStyles.bodyMdMedium14.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
        ),
      ],
    );
  }
}
