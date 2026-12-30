// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [AboutAppScreen]
class AboutAppRoute extends PageRouteInfo<void> {
  const AboutAppRoute({List<PageRouteInfo>? children})
    : super(AboutAppRoute.name, initialChildren: children);

  static const String name = 'AboutAppRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AboutAppScreen();
    },
  );
}

/// generated route for
/// [AddExpenseScreen]
class AddExpenseRoute extends PageRouteInfo<void> {
  const AddExpenseRoute({List<PageRouteInfo>? children})
    : super(AddExpenseRoute.name, initialChildren: children);

  static const String name = 'AddExpenseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddExpenseScreen();
    },
  );
}

/// generated route for
/// [ChangePasswordScreen]
class ChangePasswordRoute extends PageRouteInfo<void> {
  const ChangePasswordRoute({List<PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ChangePasswordScreen();
    },
  );
}

/// generated route for
/// [DashboardScreen]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardScreen();
    },
  );
}

/// generated route for
/// [EditExpenseScreen]
class EditExpenseRoute extends PageRouteInfo<EditExpenseRouteArgs> {
  EditExpenseRoute({
    Key? key,
    required ExpenseEntity expense,
    List<PageRouteInfo>? children,
  }) : super(
         EditExpenseRoute.name,
         args: EditExpenseRouteArgs(key: key, expense: expense),
         initialChildren: children,
       );

  static const String name = 'EditExpenseRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditExpenseRouteArgs>();
      return EditExpenseScreen(key: args.key, expense: args.expense);
    },
  );
}

class EditExpenseRouteArgs {
  const EditExpenseRouteArgs({this.key, required this.expense});

  final Key? key;

  final ExpenseEntity expense;

  @override
  String toString() {
    return 'EditExpenseRouteArgs{key: $key, expense: $expense}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditExpenseRouteArgs) return false;
    return key == other.key && expense == other.expense;
  }

  @override
  int get hashCode => key.hashCode ^ expense.hashCode;
}

/// generated route for
/// [ExpensesScreen]
class ExpensesRoute extends PageRouteInfo<ExpensesRouteArgs> {
  ExpensesRoute({Key? key, bool showFab = true, List<PageRouteInfo>? children})
    : super(
        ExpensesRoute.name,
        args: ExpensesRouteArgs(key: key, showFab: showFab),
        initialChildren: children,
      );

  static const String name = 'ExpensesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ExpensesRouteArgs>(
        orElse: () => const ExpensesRouteArgs(),
      );
      return ExpensesScreen(key: args.key, showFab: args.showFab);
    },
  );
}

class ExpensesRouteArgs {
  const ExpensesRouteArgs({this.key, this.showFab = true});

  final Key? key;

  final bool showFab;

  @override
  String toString() {
    return 'ExpensesRouteArgs{key: $key, showFab: $showFab}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ExpensesRouteArgs) return false;
    return key == other.key && showFab == other.showFab;
  }

  @override
  int get hashCode => key.hashCode ^ showFab.hashCode;
}

/// generated route for
/// [ForgotPasswordScreen]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPasswordScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [PersonalInformationScreen]
class PersonalInformationRoute
    extends PageRouteInfo<PersonalInformationRouteArgs> {
  PersonalInformationRoute({
    Key? key,
    required String username,
    required String email,
    required int userId,
    required DateTime createdAt,
    List<PageRouteInfo>? children,
  }) : super(
         PersonalInformationRoute.name,
         args: PersonalInformationRouteArgs(
           key: key,
           username: username,
           email: email,
           userId: userId,
           createdAt: createdAt,
         ),
         initialChildren: children,
       );

  static const String name = 'PersonalInformationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PersonalInformationRouteArgs>();
      return PersonalInformationScreen(
        key: args.key,
        username: args.username,
        email: args.email,
        userId: args.userId,
        createdAt: args.createdAt,
      );
    },
  );
}

class PersonalInformationRouteArgs {
  const PersonalInformationRouteArgs({
    this.key,
    required this.username,
    required this.email,
    required this.userId,
    required this.createdAt,
  });

  final Key? key;

  final String username;

  final String email;

  final int userId;

  final DateTime createdAt;

  @override
  String toString() {
    return 'PersonalInformationRouteArgs{key: $key, username: $username, email: $email, userId: $userId, createdAt: $createdAt}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PersonalInformationRouteArgs) return false;
    return key == other.key &&
        username == other.username &&
        email == other.email &&
        userId == other.userId &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      username.hashCode ^
      email.hashCode ^
      userId.hashCode ^
      createdAt.hashCode;
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
    : super(RegisterRoute.name, initialChildren: children);

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreen();
    },
  );
}

/// generated route for
/// [SettingsScreen]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsScreen();
    },
  );
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}
