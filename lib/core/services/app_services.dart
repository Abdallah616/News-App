import 'package:news_app/core/services/shared_preferences_service.dart';

abstract class AppServices {
  static Future<void> init() async {
    await SharedPreferencesService.init();
  }
}
