import 'package:get/get.dart';

// هذا المتحكم يمثل حالة اللعبة (Game State) بعيدًا عن واجهة المستخدم.
class GameController extends GetxController {
  // متغير تفاعلي (Reactive) يوضح هل اللاعب حي أم لا.
  // أي Widget أو مكوّن يمكنه مراقبة هذا المتغير والتفاعل مع تغيّره.
  final isPlayerAlive = true.obs;
}

