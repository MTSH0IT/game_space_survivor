import 'package:flame/components.dart';

// مكوّن اللاعب المعتمد على SpriteComponent.
// مسؤول عن الشكل البصري للاعب داخل عالم اللعبة.
class PlayerComponent extends SpriteComponent {
  PlayerComponent({
    super.position,
    // Anchor.center يجعل position تمثل مركز اللاعب.
    super.anchor = Anchor.center,
    Vector2? size,
  }) : super(
         // حجم افتراضي للاعب، ويمكن تغييره لاحقًا حسب تصميم اللعبة.
         size: size ?? Vector2.all(90),
       );

  @override
  Future<void> onLoad() async {
    // تحميل صورة اللاعب من assets/images/player.png
    // Flame يضيف images/ تلقائيًا لمسارات الصور الافتراضية.
    sprite = await Sprite.load('player.png');
    await super.onLoad();
  }
}
