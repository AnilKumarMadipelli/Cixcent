import 'package:cixcent_assignment/app/modules/authentication/home/home_binding.dart';
import 'package:cixcent_assignment/app/modules/authentication/home/home_view.dart';
import 'package:cixcent_assignment/app/modules/authentication/login/login_binding.dart';
import 'package:cixcent_assignment/app/modules/authentication/login/login_view.dart';
import 'package:cixcent_assignment/app/modules/authentication/search/search_binding.dart';
import 'package:cixcent_assignment/app/modules/authentication/search/search_view.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final INITIAL = AppRoutes.login;

  static getPageWithTransition({
    required String name,
    required GetPageBuilder page,
    Bindings? binding,
    List<Bindings>? bindings,
    List<GetMiddleware>? middlewares,
    transition = Transition.rightToLeft,
    duration = 600,
  }) =>
      GetPage(
        name: name,
        page: page,
        binding: binding,
        bindings: bindings ?? [],
        transition: transition,
        middlewares: middlewares ?? [],
        transitionDuration: Duration(milliseconds: duration),
      );

  static final List<GetPage> pages = [
    getPageWithTransition(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    getPageWithTransition(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),

    getPageWithTransition(
      name: AppRoutes.search,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
  ];
}