part of '../widgets.dart';

class DateSelectModal extends StatefulWidget {
  const DateSelectModal({
    super.key,
    this.title,
    this.initialSelectedDate,
    this.minDate,
    this.enablePastDates = true,
  });

  final String? title;
  final DateTime? initialSelectedDate;
  final DateTime? minDate;
  final bool enablePastDates;

  static Future<DateTime?> show(
    BuildContext context, {
    DateTime? initialSelectedDate,
    DateTime? minDate,
    bool enablePastDates = true,
    String? title,
  }) async {
    DateTime? result = await CustomBottomSheet.show(
      context: context,
      builder: (context) {
        return DateSelectModal(
          title: title,
          minDate: minDate,
          initialSelectedDate: initialSelectedDate,
          enablePastDates: enablePastDates,
        );
      },
      // title: 'التاريخ',
    );

    return result;
  }

  @override
  State<DateSelectModal> createState() => _DateSelectModalState();
}

class _DateSelectModalState extends State<DateSelectModal> {
  DateTime? selectedDate;

  void _onSelectionChanged(DateRangePickerSelectionChangedArgs args) {
    final value = args.value as DateTime;

    setState(() {
      selectedDate = value;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spaces.spacing800,
      children: [
        Container(
          height: 286.h,
          padding: EdgeInsets.all(context.spaces.spacing400),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(context.corners.lg),
            color: context.colors.grey50,
          ),
          child: SfDateRangePicker(
            initialSelectedDate: widget.initialSelectedDate,
            onSelectionChanged: _onSelectionChanged,
            showNavigationArrow: true,
            headerHeight: 38.h,
            headerStyle: DateRangePickerHeaderStyle(
              textAlign: TextAlign.center,
              textStyle: context.textStyles.bodyMdMedium16.copyWith(
                color: context.colors.grey800,
              ),
              backgroundColor: context.colors.grey50,
            ),

            selectionShape: DateRangePickerSelectionShape.rectangle,
            backgroundColor: context.colors.grey50,
            monthCellStyle: DateRangePickerMonthCellStyle(
              todayTextStyle: context.textStyles.bodyMdMedium16.copyWith(
                color: context.colors.grey600,
              ),
              todayCellDecoration: const BoxDecoration(),
              trailingDatesTextStyle: context.textStyles.bodyMdMedium16
                  .copyWith(color: context.colors.grey400),
              leadingDatesTextStyle: context.textStyles.bodyMdMedium16.copyWith(
                color: context.colors.grey400,
              ),
            ),

            rangeSelectionColor: context.colors.primary50,
            selectionColor: context.colors.primary600,

            minDate: widget.minDate,
            enablePastDates: widget.enablePastDates,
            startRangeSelectionColor: context.colors.primary500,
            endRangeSelectionColor: context.colors.primary500,
            todayHighlightColor: context.colors.primary500,
            monthViewSettings: DateRangePickerMonthViewSettings(
              showTrailingAndLeadingDates: true,
              viewHeaderHeight: 32.h,
              firstDayOfWeek: 6,

              viewHeaderStyle: DateRangePickerViewHeaderStyle(
                textStyle: context.textStyles.bodyMdMedium14.copyWith(
                  color: context.colors.grey600,
                ),
              ),
            ),
          ),
        ),

        ButtonPrimaryWidget(
          onPressed: () {
            context.popX(selectedDate);
          },

          label: 'تاكيد',
        ),
      ],
    );
  }
}
