import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/di/injection.dart';
import 'package:flutter_expense_tracker_app/core/language/language_cubit.dart';
import 'package:flutter_expense_tracker_app/core/language/translations/app_localizations.dart';
import 'package:flutter_expense_tracker_app/core/storage/token_storage.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_theme.dart';
import 'package:flutter_expense_tracker_app/core/theme/theme_cubit.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/register_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/cubit/change_password_cubit.dart';

final appRouter = AppRouter();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              RegisterCubit(registerUseCase: sl<RegisterUseCase>()),
        ),
        BlocProvider(
          create: (context) => LoginCubit(
            loginUsecase: sl<LoginUsecase>(),
            tokenStorage: sl<TokenStorage>(),
          ),
        ),
        BlocProvider<ExpenseCubit>(create: (context) => sl<ExpenseCubit>()),
        BlocProvider<ChangePasswordCubit>(
          create: (context) => sl<ChangePasswordCubit>(),
        ),
        BlocProvider(create: (context) => ThemeCubit()..loadTheme()),
        BlocProvider<LanguageCubit>(
          create: (context) => sl<LanguageCubit>()..loadLanguage(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return BlocBuilder<LanguageCubit, String>(
            builder: (context, languageCode) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,

                // Theme
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

                // Localization
                locale: Locale(languageCode),

                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,

                routerConfig: appRouter.config(),
              );
            },
          );
        },
      ),
    );
  }
}
