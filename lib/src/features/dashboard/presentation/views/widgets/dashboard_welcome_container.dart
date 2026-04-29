part of 'dashboard_widgets.dart';

class DashboardWelcomeContainer extends ConsumerWidget {
  const DashboardWelcomeContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final employee = ref.watch(sessionStateProvider)?.employee;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget(
          DateTime.now().greetingMessage,
          style: context.textStyles.displayLgMedium18.copyWith(
            color: context.colors.grey900,
          ),
        ),
        TextWidget(
          // employee?.employeeNameA ?? '',
          context.localizedName(employee?.employeeNameA, employee?.employeeNameE),
          style: context.textStyles.displayXLgBold20.copyWith(
            color: context.colors.grey900,
          ),
        ),
      ],
    );
  }
}
