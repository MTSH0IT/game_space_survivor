import 'package:flame/game.dart';

import '../controllers/game_controller.dart';
import '../data/components/player_component.dart';

// كلاس اللعبة الرئيسي في Flame.
// يحتوي منطق اللعب والمكوّنات، وليس واجهة Flutter UI.
class SpaceSurvivorGame extends FlameGame {
  SpaceSurvivorGame({required this.gameController});

  // مرجع لمتحكم GetX لإدارة حالة اللعبة بشكل منفصل ومنظم.
  final GameController gameController;

  // يبدأ اللاعب بقيمة null لأن onGameResize قد يعمل قبل onLoad.
  PlayerComponent? _player;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // إنشاء اللاعب في منتصف الشاشة.
    _player = PlayerComponent(position: size / 2);

    // إضافة اللاعب لشجرة مكونات Flame.
    await add(_player!);
  }

  @override
  void onGameResize(Vector2 canvasSize) {
    super.onGameResize(canvasSize);

    // عند تغيير حجم الشاشة نعيد تمركز اللاعب في المنتصف.
    final player = _player;
    if (player != null && children.contains(player)) {
      player.position = canvasSize / 2;
    }
  }
}
