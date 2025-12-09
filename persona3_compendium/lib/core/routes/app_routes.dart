import 'package:get/get.dart';
import '../../features/persona/presentation/controllers/persona_controller.dart';
import '../../features/persona/presentation/views/home_view.dart';
import '../../features/splash/presentation/views/splash_view.dart';

/// Application route definitions.
abstract class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';

  static List<GetPage<Object?>> get pages => <GetPage<Object?>>[
        GetPage<Object?>(
          name: splash,
          page: () => const SplashView(),
        ),
        GetPage<Object?>(
          name: home,
          page: () => const HomeView(),
          binding: BindingsBuilder<Object?>(() {
            Get.lazyPut<PersonaController>(() => PersonaController());
          }),
        ),
      ];
}
