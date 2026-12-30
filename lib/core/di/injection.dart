import 'package:flutter_expense_tracker_app/core/language/language_cubit.dart';
import 'package:flutter_expense_tracker_app/core/network/api_client.dart';
import 'package:flutter_expense_tracker_app/core/storage/token_storage.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_expense_tracker_app/features/auth/presentation/cubit/register_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/data/datasources/expense_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/expenses/data/repository/expense_repo_impl.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/repositories/expense_repository.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/add_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/delete_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/expenses_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/get_expense_by_id_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/search_expenses_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/domain/usecases/update_expense_usecase.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/profile/data/datasource/change_password_remote_datasource.dart';
import 'package:flutter_expense_tracker_app/features/profile/data/repositories/change_password_ropository_impl.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/repositories/change_password_repository.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/cubit/change_password_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<TokenStorage>(() => TokenStorage());
  // api clent
  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(tokenStorage: sl<TokenStorage>()),
  );
  //remote data source
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasource(dio: sl<ApiClient>().dio),
  );
  //Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDatasource: sl<AuthRemoteDatasource>()),
  );
  // usecase
  sl.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(repository: sl<AuthRepository>()),
  );
  // cubit
  sl.registerFactory<RegisterCubit>(
    () => RegisterCubit(registerUseCase: sl<RegisterUseCase>()),
  );
  sl.registerLazySingleton<LoginUsecase>(() => LoginUsecase(repository: sl()));
  sl.registerFactory<LoginCubit>(
    () => LoginCubit(loginUsecase: sl(), tokenStorage: sl()),
  );

  sl.registerLazySingleton<ExpenseRemoteDatasource>(
    () => ExpenseRemoteDatasource(dio: sl<ApiClient>().dio),
  );
  sl.registerLazySingleton<ExpenseRepository>(
    () => ExpenseRepoImpl(remoteDatasource: sl<ExpenseRemoteDatasource>()),
  );

  sl.registerLazySingleton<ExpensesUsecase>(
    () => ExpensesUsecase(repository: sl()),
  );
  sl.registerFactory<ExpenseCubit>(
    () => ExpenseCubit(
      expensesUsecase: sl<ExpensesUsecase>(),
      addExpenseUsecase: sl<AddExpenseUsecase>(),
      getExpenseByIdUsecase: sl<GetExpenseByIdUsecase>(),
      updateExpenseUsecase: sl<UpdateExpenseUsecase>(),
      deleteExpenseUsecase: sl<DeleteExpenseUsecase>(),
      searchExpensesUsecase: sl<SearchExpensesUsecase>(),
    ),
  );

  sl.registerLazySingleton<AddExpenseUsecase>(
    () => AddExpenseUsecase(repository: sl<ExpenseRepository>()),
  );
  sl.registerLazySingleton<GetExpenseByIdUsecase>(
    () => GetExpenseByIdUsecase(repository: sl<ExpenseRepository>()),
  );
  sl.registerLazySingleton<UpdateExpenseUsecase>(
    () => UpdateExpenseUsecase(repository: sl<ExpenseRepository>()),
  );
  sl.registerLazySingleton<DeleteExpenseUsecase>(
    () => DeleteExpenseUsecase(repository: sl<ExpenseRepository>()),
  );
  sl.registerLazySingleton<SearchExpensesUsecase>(
    () => SearchExpensesUsecase(repository: sl<ExpenseRepository>()),
  );
  // Change Password Remote DataSource
  sl.registerLazySingleton<ChangePasswordRemoteDatasource>(
    () => ChangePasswordRemoteDatasource(dio: sl<ApiClient>().dio),
  );
  // Change Password Repository
  sl.registerLazySingleton<ChangePasswordRepository>(
    () => ChangePasswordRepositoryImpl(
      remoteDatasource: sl<ChangePasswordRemoteDatasource>(),
    ),
  );
  // Change Password UseCase
  sl.registerLazySingleton<ChangePasswordUsecase>(
    () => ChangePasswordUsecase(repository: sl<ChangePasswordRepository>()),
  );
  // Change Password Cubit
  sl.registerFactory<ChangePasswordCubit>(
    () =>
        ChangePasswordCubit(changePasswordUsecase: sl<ChangePasswordUsecase>()),
  );
  // Language Cubit
  sl.registerLazySingleton<LanguageCubit>(() => LanguageCubit());
}
