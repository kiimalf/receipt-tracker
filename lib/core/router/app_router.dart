import 'package:go_router/go_router.dart';
import 'package:receipt_tracker/features/transaction/presentation/pages/expense_detail_page.dart';
import 'package:receipt_tracker/features/transaction/presentation/pages/expense_form_page.dart';
import 'package:receipt_tracker/features/transaction/presentation/pages/transaction_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import 'app_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) {
        return const LoginPage();
      }
    ),
    GoRoute(
      path: '/expense/detail',
      builder: (context, state) {
        return const ExpenseDetailPage();
      }
    ),
    GoRoute(
      path: '/expense/form',
      builder: (context, state) {
        return const ExpenseFormPage();
      }
    ),


    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) {
                return const DashboardPage();
              }
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/transaction',
              builder: (context, state) {
                return const TransactionPage();
              }
            ),
          ],
        ),
      ],
    ),
  ],
);