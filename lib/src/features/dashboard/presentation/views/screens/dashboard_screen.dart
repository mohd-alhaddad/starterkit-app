part of 'dashboard_screens.dart';

@RoutePage()
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    ref.watch(shiftStateProvider);
    return AppScaffold(
      backgroundWidget: ContainerGradientBg(height: 180.h, startColor: const Color(0xFFA6A7FF)),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        spacing: context.spaces.spacing600,
        children: [
          const DashboardHeader(),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref
                  ..refresh(locationStateProvider.future)
                  ..refresh(shiftStateProvider.future);
              },
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: context.spaces.spacing400),
                children: [
                  const DashboardWelcomeContainer(),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
