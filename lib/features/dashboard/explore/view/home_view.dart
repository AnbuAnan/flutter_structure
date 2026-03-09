import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/app/common_widgets/button.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Button("mcq", key: ValueKey("egdd"), onPressed: () => navigationService.pushNamed(Routes.mcqDetail), fullSize: false)));
  }
}
