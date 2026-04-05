import 'package:get/get.dart';

import '../../features/game/controllers/game_controller.dart';

// هذا الملف مسؤول عن تسجيل الاعتمادات (Dependencies) عند بدء التطبيق.
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // تسجيل GameController بشكل دائم (permanent) ليبقى متاحًا طوال عمر التطبيق.
    Get.put<GameController>(GameController(), permanent: true);
  }
}

