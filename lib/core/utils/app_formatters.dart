import 'package:flutter/material.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:intl/intl.dart';

class ExpenseCategoryStyle {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const ExpenseCategoryStyle({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });
}

class AppFormatters {
  AppFormatters._();

  static final NumberFormat _decimalCurrencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final NumberFormat _wholeCurrencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String formatDate(DateTime date) {
    return '${date.day} ${_months[date.month - 1]} ${date.year}';
  }

  static String formatTotalCurrency(double amount) {
    return _decimalCurrencyFormat.format(amount);
  }

  static String formatExpenseCurrency(double amount) {
    final isWhole = amount == amount.roundToDouble();
    return isWhole
        ? _wholeCurrencyFormat.format(amount)
        : _decimalCurrencyFormat.format(amount);
  }

  static ExpenseCategoryStyle resolveExpenseCategoryStyle(String title) {
    final normalized = title.toLowerCase();

    if (normalized.contains('shop') ||
        normalized.contains('cloth') ||
        normalized.contains('grocer') ||
        normalized.contains('mart') ||
        normalized.contains('amazon')) {
      return const ExpenseCategoryStyle(
        icon: Icons.shopping_cart_outlined,
        iconColor: AppColors.primary,
        backgroundColor: AppColors.lightPurple,
      );
    }

    if (normalized.contains('food') ||
        normalized.contains('lunch') ||
        normalized.contains('dinner') ||
        normalized.contains('breakfast') ||
        normalized.contains('coffee') ||
        normalized.contains('cafe') ||
        normalized.contains('meal') ||
        normalized.contains('snack')) {
      return const ExpenseCategoryStyle(
        icon: Icons.restaurant_rounded,
        iconColor: AppColors.foodIcon,
        backgroundColor: AppColors.foodBackground,
      );
    }

    if (normalized.contains('transport') ||
        normalized.contains('cab') ||
        normalized.contains('uber') ||
        normalized.contains('ola') ||
        normalized.contains('bus') ||
        normalized.contains('train') ||
        normalized.contains('metro') ||
        normalized.contains('fuel') ||
        normalized.contains('petrol') ||
        normalized.contains('travel')) {
      return const ExpenseCategoryStyle(
        icon: Icons.directions_car_outlined,
        iconColor: AppColors.primary,
        backgroundColor: AppColors.lightPurple,
      );
    }

    if (normalized.contains('rent') ||
        normalized.contains('home') ||
        normalized.contains('house') ||
        normalized.contains('flat') ||
        normalized.contains('room')) {
      return const ExpenseCategoryStyle(
        icon: Icons.home_outlined,
        iconColor: AppColors.rentIcon,
        backgroundColor: AppColors.rentBackground,
      );
    }

    return const ExpenseCategoryStyle(
      icon: Icons.receipt_long_outlined,
      iconColor: AppColors.primary,
      backgroundColor: AppColors.lightPurple,
    );
  }
}
