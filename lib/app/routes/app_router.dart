import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/views/forgot_password_screen.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/views/login_screen.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/views/register_screen.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/views/splash_screen.dart';
import 'package:flutter_expense_tracker_app/features/dashboard/presentation/views/dashboard_screen.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/entities/expense_entity.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/views/add_expense_screen.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/views/edit_expense_screen.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/views/expenses_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/about_app_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/change_password_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/personal_information_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/profile_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/settings_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: ForgotPasswordRoute.page),
    AutoRoute(page: RegisterRoute.page),
    AutoRoute(page: DashboardRoute.page),
    AutoRoute(page: ExpensesRoute.page),
    AutoRoute(page: AddExpenseRoute.page),
    AutoRoute(page: ProfileRoute.page),
    AutoRoute(page: EditExpenseRoute.page),
    AutoRoute(page: PersonalInformationRoute.page),
    AutoRoute(page: SettingsRoute.page),
    AutoRoute(page: ChangePasswordRoute.page),
    AutoRoute(page: AboutAppRoute.page),
  ];
}
