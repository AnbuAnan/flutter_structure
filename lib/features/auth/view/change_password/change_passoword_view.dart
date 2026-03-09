import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/app/common_widgets/tap_outside_unfocus.dart';
import 'package:surgtest/features/auth/view/change_password/change_password_controller.dart';

class ChangePasswordView extends ConsumerWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(changePasswordControllerProvider.notifier);
    final state = ref.watch(changePasswordControllerProvider);
    return TapOutsideUnfocus(
        child: Scaffold(
      body: PopScope(canPop: !state.isLoading, child: SafeArea(child: Form(child: Container()))),
    ));
  }
}
