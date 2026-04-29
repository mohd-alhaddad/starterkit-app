import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:starterkit/src/config/app_router.gr.dart';
import 'package:starterkit/src/core/extensions/extensions.dart';
import 'package:starterkit/src/core/widgets/widgets.dart';

@RoutePage()
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      child: Column(
        spacing: context.spaces.spacing400,
        children: [
          const Expanded(child: Center(child: Text('مرحبا'))),
          ButtonPrimaryWidget(onPressed: () {
            context.pushRoute(const AuthLoginRoute());
          }, label: 'Next'),
        ],
      ),
    );
  }
}
