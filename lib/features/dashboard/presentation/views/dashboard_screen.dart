import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/app/routes/app_router.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/features/dashboard/widgets/dashboard_bottom_navigation.dart';
import 'package:flutter_expense_tracker_app/features/dashboard/widgets/dashboard_header.dart';
import 'package:flutter_expense_tracker_app/features/dashboard/widgets/recent_expenses_section.dart';
import 'package:flutter_expense_tracker_app/features/dashboard/widgets/total_expenses_card.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_cubit.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/cubit/expense_state.dart';
import 'package:flutter_expense_tracker_app/features/expenses/presentation/views/expenses_screen.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/views/profile_screen.dart';

@RoutePage()
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseCubit>().getExpenses();
    });
  }

  Future<void> _openAddExpense() async {
    final result = await context.router.push<bool>(const AddExpenseRoute());
    if (result == true && mounted) {
      context.read<ExpenseCubit>().getExpenses();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _buildHomeScreen(),
          const ExpensesScreen(showFab: false),
          const ProfileScreen(),
        ],
      ),
      floatingActionButton: selectedIndex == 0 || selectedIndex == 1
          ? FloatingActionButton(
              onPressed: _openAddExpense,
              shape: const CircleBorder(),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 4,
              child: const Icon(Icons.add_rounded, size: 28),
            )
          : null,
      bottomNavigationBar: DashboardBottomNavigation(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildHomeScreen() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DashboardHeader(
              onAvatarTap: () {
                setState(() {
                  selectedIndex = 2;
                });
              },
            ),
            const SizedBox(height: 22),
            BlocBuilder<ExpenseCubit, ExpenseState>(
              builder: (context, state) {
                if (state is ExpenseSuccess) {
                  final now = DateTime.now();
                  final total = state.expenses.fold<double>(0, (sum, expense) {
                    final isCurrentMonth =
                        expense.createdAt.month == now.month &&
                        expense.createdAt.year == now.year;
                    return isCurrentMonth ? sum + expense.amount : sum;
                  });
                  return TotalExpensesCard(totalExpenses: total);
                }
                return const TotalExpensesCard(totalExpenses: 0);
              },
            ),
            const SizedBox(height: 24),
            RecentExpensesSection(
              onSeeAllTap: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
