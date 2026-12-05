import 'package:e_pocket/pages/auth/add_first_wallet_page.dart';
import 'package:e_pocket/pages/auth/add_user_page.dart';
import 'package:e_pocket/pages/dashboard/about_page.dart';
import 'package:e_pocket/pages/dashboard/dashboard_page.dart';
import 'package:e_pocket/pages/onboarding/initial_wallet_setup.dart';
import 'package:e_pocket/pages/onboarding/onboarding_page_one.dart';
import 'package:e_pocket/pages/onboarding/onboarding_page_three.dart';
import 'package:e_pocket/pages/onboarding/onboarding_page_two.dart';
import 'package:e_pocket/pages/onboarding/welcome_page.dart';
import 'package:e_pocket/pages/splash/splash_page.dart';
import 'package:e_pocket/pages/walet_management/add_wallet_page.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  const AppRoutes._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static const String initialRoute = SplashPage.name;

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SplashPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashPage(),
        );

      case WelcomePage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const WelcomePage(),
        );

      case OnboardingPageOne.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnboardingPageOne(),
        );

      case OnboardingPageTwo.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnboardingPageTwo(),
        );

      case OnboardingPageThree.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const OnboardingPageThree(),
        );

      case InitialWalletSetup.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const InitialWalletSetup(),
        );

      case AddUserPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddUserPage(),
        );

      case AddFirstWalletPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddFirstWalletPage(),
        );

      case AddWalletPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AddWalletPage(),
        );

      case DashboardPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const DashboardPage(),
        );

      case AboutPage.name:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const AboutPage(),
        );

      default:
        return _errorRoute(settings);
    }
  }

  static Route<dynamic> _errorRoute(RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text("Page not found")),
        body: Center(child: Text("NO route defined for ${settings.name}")),
      ),
    );
  }
}
