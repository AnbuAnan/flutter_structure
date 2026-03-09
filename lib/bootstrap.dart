import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sentry_logging/sentry_logging.dart';
import 'package:surgtest/features/auth/data/auth_repository.dart';
import 'package:surgtest/features/auth/service/auth_service.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/main.dart';
import 'package:surgtest/router.dart';
import 'package:surgtest/core/enums/environment.dart';
import 'package:surgtest/utils/firebase_options/firebase_option_uat.dart';
import 'package:surgtest/utils/firebase_options/firebase_options_dev.dart';
import 'package:surgtest/utils/firebase_options/firebase_options_prod.dart';
import 'package:surgtest/utils/logger.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:surgtest/utils/maintenance_checker.dart';
import 'package:surgtest/utils/provider_observer.dart';

class Bootstrap {
  configureApp() async {
    WidgetsFlutterBinding.ensureInitialized();
    configureLogger();
    await deviceService.initPlatformPackageInfo();
    await Firebase.initializeApp(options: getFirebaseOption(deviceService.environment!));

    usePathUrlStrategy();

    // * App Orientations setup
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // * Show some error UI if any uncaught exception happens
    FlutterError.onError = (FlutterErrorDetails details) {
      FlutterError.presentError(details);
      debugPrint(details.toString());
    };
    // * Handle errors from the underlying platform/OS
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      debugPrint(error.toString());
      return true;
    };

    await appConfigService.configure();
    await analyticsService.init();
    await preferenceService.init();

    await SentryFlutter.init(
      (options) async {
        options.dsn = await deviceService.environment == AppEnvironment.production ? appConfigService.config.sentry?.dsn : appConfigService.config.sentry?.dsn;
        //options.debug = !kReleaseMode;
        options.tracesSampleRate = 1.0;
        options.addIntegration(LoggingIntegration());
        options.environment = deviceService.envString();
        options.release = deviceService.version;
      },
      appRunner: () => runApp(ProviderScope(observers: [MyObserver()], child: const MyApp())),
    );
  }

  InitializeApp() async {
    try {
      try {
        await maintenanceChecker().versionCheck();
      } catch (e) {
        debugPrint("maintenance_checker_error $e");
      }
      try {
        await updateCheckerService.versionCheck();
      } catch (e) {
        debugPrint("Update_checker_error $e");
      }

      if (preferenceService.getBearerToken().isNotEmpty || preferenceService.getBearerToken() != '') {
        try {
          final authRepo = await providerContainer.read(authRepositoryProvider);
          await authRepo.Oboardingnavgiation(forceRefresh: true);

          // TODO : revisit for notification
          // locator<PushNotificationService>().configure(preferenceService.getUser()!.phone!);

          // Sentry.configureScope((scope) => scope.setUser(SentryUser(
          //     id: preferenceService.getUser()!.id.toString(),
          //     username: preferenceService.getUser()!.phone,
          //     email: preferenceService.getUser()!.email,
          //     name: "${preferenceService.getUser()!.firstName ?? ''} ${preferenceService.getUser()!.lastName ?? ''}",
          //     data: preferenceService.getUser()!.toJson())));
        } catch (ex, s) {
          Logger.e(ex.toString(), s: s);
          return;
        }
      } else {
        Future.delayed(const Duration(milliseconds: 2500)).then((value) async {
          // await networkService.init();
          navigationService.popAllAndPushNamed(Routes.email);
        });
      }
    } catch (e) {
      debugPrint("EXCEPTION $e");
    }
  }

  getFirebaseOption(AppEnvironment appEnvironment) {
    switch (appEnvironment) {
      case AppEnvironment.dev:
        return Platform.isIOS ? DefaultFirebaseOptionsDev.ios : DefaultFirebaseOptionsDev.android;
      case AppEnvironment.staging:
        return Platform.isIOS ? DefaultFirebaseOptionsUAT.ios : DefaultFirebaseOptionsUAT.android;
      case AppEnvironment.production:
        return Platform.isIOS ? DefaultFirebaseOptionsProd.ios : DefaultFirebaseOptionsProd.android;

      default:
    }
  }

  
}
