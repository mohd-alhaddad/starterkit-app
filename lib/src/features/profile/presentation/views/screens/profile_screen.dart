part of 'profile_screens.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Center(
        child: TextWidget('Profile', style: context.textStyles.bodySmRegular12.copyWith(color: context.colors.black)),
      ),
    );
  }
}
