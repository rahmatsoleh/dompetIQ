import 'package:dompet_iq/pages/category_page.dart';
import 'package:dompet_iq/pages/chart_detail_page.dart';
import 'package:dompet_iq/pages/login_page.dart';
import 'package:dompet_iq/pages/onboarding_page.dart';
import 'package:dompet_iq/pages/screens/main_screen.dart';
import 'package:dompet_iq/pages/screens/transaction_page.dart';
import 'package:dompet_iq/providers/OnBoardingProvider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: "/",
  redirect: (context, state) {
    final provider = context.read<OnBoardingProvider>();
    final hasBeenOnBoarding = provider.hasSeenOnboarding;

    if (state.matchedLocation == "/" && hasBeenOnBoarding) {
      return "/login";
    }

    return null;
  },
  routes: [
    GoRoute(
      path: "/",
      name: OnboardingPage.routeName,
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: "/login",
      name: LoginPage.routeName,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: "/main",
      name: MainScreen.routeName,
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: "/transaction",
      name: TransactionPage.routeName,
      builder: (context, state) => const TransactionPage(),
    ),
    GoRoute(
      path: "/chart-detail",
      name: ChartDetailPage.routeName,
      builder: (context, state) => const ChartDetailPage(),
    ),
    GoRoute(
      path: "/category",
      name: CategoryPage.routeName,
      builder: (context, state) => CategoryPage(),
    ),
  ],
);
