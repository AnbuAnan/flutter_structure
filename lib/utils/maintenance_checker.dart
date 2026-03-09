import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/router.dart';
import 'package:surgtest/services/appconfig_service/appconfig_model.dart';
import 'package:surgtest/utils/logger.dart';

class maintenanceChecker {
  versionCheck() async {
    final PackageInfo info = await PackageInfo.fromPlatform();
    final String currentVersion = info.version;

    final AppConfig appConfig = appConfigService.config;

    final AppMaintenance? appMaintenance = appConfig.appMaintenance;

    try {
      print("appStore.version: ${appMaintenance}");
      print("current.version: $currentVersion");

      if (int.parse(appMaintenance!.showVersionAndBelow!.replaceAll(".", "")) > int.parse(currentVersion.replaceAll(".", ""))) {
        String message = 'New  maintenance Available';

        analyticsService.logScreenName("maintenance_dialog");
        analyticsService.logEvent("maintenance_dialog", <String, dynamic>{'version': appMaintenance.showVersionAndBelow, 'message': message});

        if (Platform.isIOS && appMaintenance.enableMaintenanceOnIos == true) {
          return await navigationService.popAllAndPushNamed(Routes.maintenance);
        } else if (Platform.isAndroid && appMaintenance.enableMaintenanceOnAndroid == true) {
          return await navigationService.popAllAndPushNamed(Routes.maintenance);
        }
      }
    } catch (exception, stacktrace) {
      Logger.e("Unable to check for version info", e: exception, s: stacktrace);
      
    }
  }
}