import 'package:get/get.dart';

import 'package:jogjasplorasi/core/di/getx_injection.dart';
import 'package:jogjasplorasi/data/services/favorite_service.dart';
import 'package:jogjasplorasi/database/database_seeder.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';
import 'package:jogjasplorasi/core/services/notification_service.dart';
import 'package:jogjasplorasi/core/bootstrap/hive_init.dart';

abstract final class AppInit {
  static Future<bool> initialize() async {
    await HiveInit.initialize();
    await DatabaseSeeder.seedInitialData();
    await setupGetXDependencies();

    final notificationService = Get.find<NotificationService>();
    await notificationService.init();
    await notificationService.scheduleDefaultReminders();

    final isLoggedIn = await Get.find<AuthService>().isLoggedIn();
    await Get.find<FavoriteService>().refreshDestinationFlags();
    return isLoggedIn;
  }
}
