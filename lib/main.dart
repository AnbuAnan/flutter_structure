import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';
import 'package:surgtest/app/constants/strings.dart';
import 'package:surgtest/app/styles/dark_theme.dart';
import 'package:surgtest/app/styles/light_theme.dart';
import 'package:surgtest/core/enums/environment.dart';
import 'package:surgtest/services/analytics_service.dart';

import 'package:surgtest/utils/dialog_manager.dart';

import 'package:surgtest/utils/logger.dart';

Future<Null> main() async {
  runZonedGuarded(() async {
   await bootStrap.configureApp();
  }, (error, stack) {
    Logger.e("Zoned Error", e: error, s: stack);
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    analyticsService.logEvent(Strings.SessionStart, {});
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        title: "Surgtest",
        theme: LightTheme.appTheme,
        darkTheme: DarkTheme.appTheme,
        themeMode: ThemeMode.system,
        builder: _setupDialogManager,
        debugShowCheckedModeBanner: deviceService.environment == AppEnvironment.dev ? true : false,
        initialRoute: '/',
        navigatorKey: navigationService.navigatorKey,
        navigatorObservers: [RouteObserver(), AnalyticsService.observer, SentryNavigatorObserver()],
        onGenerateRoute: (settings) => AppRouter.generateRoute(settings),
      ),
    );
  }

  Widget _setupDialogManager(context, widget) {
    return 
    ResponsiveBreakpoints.builder(
      breakpoints: [
        const Breakpoint(start: 0, end: 450, name: MOBILE),
        const Breakpoint(start: 451, end: 800, name: TABLET),
        const Breakpoint(start: 801, end: 1920, name: DESKTOP),
        const Breakpoint(start: 1921, end: double.infinity, name: '4K')
      ],
      child:
       Navigator(
        key: dialogService.dialogNavigationKey,
        onGenerateRoute: (settings) => MaterialPageRoute(builder: (context) {
          final MediaQueryData data = MediaQuery.of(context);
          return DialogManager(
            child: MediaQuery(
              data: data.copyWith(textScaler: TextScaler.linear(1.0)),
              child: widget,
            ),
          );
        }),
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    networkService.dispose();
    super.dispose();
  }
}
