import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/bindings/app_bindings.dart';
import 'features/game/controllers/game_controller.dart';
import 'features/game/presentation/space_survivor_game.dart';

// نقطة تشغيل التطبيق.
// نستخدم WidgetsFlutterBinding لضمان جاهزية Flutter قبل تشغيل اللعبة.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SpaceSurvivorApp());
}

// هذا هو الجذر (Root) الخاص بالتطبيق.
// هنا نربط GetX مع واجهة Flutter عبر GetMaterialApp.
class SpaceSurvivorApp extends StatelessWidget {
  const SpaceSurvivorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // إخفاء شارة debug في أعلى يمين الشاشة.
      debugShowCheckedModeBanner: false,
      title: 'Space Survivor',
      // تسجيل الاعتمادات (Dependency Injection) عند بدء التطبيق.
      initialBinding: AppBindings(),
      // الصفحة الرئيسية التي تحتوي على GameWidget الخاص بـ Flame.
      home: const GamePage(),
    );
  }
}

// صفحة تعرض اللعبة فقط.
class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  // نحتفظ بنسخة واحدة من كائن اللعبة طوال عمر الصفحة.
  late final SpaceSurvivorGame _game;

  @override
  void initState() {
    super.initState();
    // جلب GameController من GetX ثم تمريره إلى كلاس اللعبة.
    _game = SpaceSurvivorGame(gameController: Get.find<GameController>());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // GameWidget هو الجسر بين Flutter UI ومحرك Flame.
      body: GameWidget(game: _game),
    );
  }
}

