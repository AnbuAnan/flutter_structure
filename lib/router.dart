import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:surgtest/features/auth/view/change_password/change_passoword_view.dart';
import 'package:surgtest/features/auth/view/otp/otp_view.dart';
import 'package:surgtest/features/auth/view/password/password_view.dart';
import 'package:surgtest/features/auth/view/register/register_view.dart';
import 'package:surgtest/features/auth/view/specialty/select_specialty_view.dart';
import 'package:surgtest/features/dashboard/dashboard.dart';
import 'package:surgtest/features/products/mcq/view/mcq_view.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/features/splash_view.dart';
import 'package:surgtest/features/auth/view/email/email_view.dart';
import 'package:surgtest/features/others/empty_view.dart';
import 'package:surgtest/features/others/maintaince.dart';
import 'package:surgtest/features/others/offline_view.dart';
import 'package:surgtest/features/others/update_view.dart';

class Routes {
  //
  static const String splash = "/";

  // Auth
  static const String email = "/auth/email";
  static const String password = "/auth/password";
  static const String otp = "/auth/otp";
  static const String change_password = "/auth/changepassword";
  static const String register = "/auth/register";
  static const String select_Speciality = "/auth/selectSpeciality";

  // Home
  static const String dashboard = "/auth/dashboard";

  // 0thers
  static const String update = "/update";
  static const String maintenance = "/maintenance";
  static const String offline = "/offline";
  static const String notfound = "/notfound";

  // MCQ
  static const String mcqDetail = "/mcq";
}

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    if (kDebugMode) {
      print("Route ${settings.name}");
    }
    analyticsService.logScreenView(settings.name);

    switch (settings.name) {
      case Routes.splash:
        return NoPushTransitionRoute(
          builder: (_) => const SplashView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.update:
        return MaterialPageRoute(
          builder: (_) => const UpdatePage(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.maintenance:
        return MaterialPageRoute(
          builder: (_) => const MaintenancePage(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.offline:
        return MaterialPageRoute(
          builder: (_) => const OfflinePage(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.email:
        return NoPushTransitionRoute(
          builder: (_) => const EmailView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.password:
        return MaterialPageRoute(
          builder: (_) => const PasswordView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.otp:
        return MaterialPageRoute(
          builder: (_) => const OTPView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.change_password:
        return MaterialPageRoute(
          builder: (_) => const ChangePasswordView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.select_Speciality:
        SelectSpecialityViewNavigation value = settings.arguments as SelectSpecialityViewNavigation;
        return MaterialPageRoute(
          builder: (_) => SelectSpecialityView(navigation: value),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.dashboard:
        return MaterialPageRoute(
          builder: (_) => const DashboardView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );
      case Routes.mcqDetail:
        return MaterialPageRoute(
          builder: (_) => const McqView(),
          settings: RouteSettings(
            name: settings.name,
          ),
        );

      default:
        return TransparentRoute(builder: (context) => PageNotFound());
    }
  }
}

class NoTransitionRoute<T> extends MaterialPageRoute<T> {
  NoTransitionRoute({required WidgetBuilder builder, RouteSettings? settings}) : super(builder: builder, settings: settings);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    return child;
  }
}

class TransparentRoute extends PageRoute<void> {
  TransparentRoute({
    required this.builder,
    RouteSettings? settings,
  }) : super(settings: settings, fullscreenDialog: false);

  final WidgetBuilder builder;

  @override
  bool get opaque => false;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 350);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    final result = builder(context);
    return FadeTransition(
      opacity: Tween<double>(begin: 0, end: 1).animate(animation),
      child: Semantics(
        scopesRoute: true,
        explicitChildNodes: true,
        child: result,
      ),
    );
  }
}

class NoPushTransitionRoute<T> extends CupertinoPageRoute<T> {
  NoPushTransitionRoute({required WidgetBuilder builder, RouteSettings? settings}) : super(builder: builder, settings: settings);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    // is popping
    if (animation.status == AnimationStatus.reverse) {
      return super.buildTransitions(context, animation, secondaryAnimation, child);
    }
    return child;
  }
}

/// NoPopTransitionRoute
/// Custom route which has no transition when popped, but has a push animation
class NoPopTransitionRoute<T> extends MaterialPageRoute<T> {
  NoPopTransitionRoute({required WidgetBuilder builder, RouteSettings? settings}) : super(builder: builder, settings: settings);

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    // is pushing
    if (animation.status == AnimationStatus.forward) {
      return super.buildTransitions(context, animation, secondaryAnimation, child);
    }
    return child;
  }
}

class RouteUtils {
  static RoutePredicate withNameLike(String name) {
    return (Route<dynamic> route) {
      return !route.willHandlePopInternally && route is ModalRoute && route.settings.name != null && route.settings.name!.contains(name);
    };
  }
}
