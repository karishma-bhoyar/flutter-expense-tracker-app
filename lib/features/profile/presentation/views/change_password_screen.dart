import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expense_tracker_app/core/language/app_language.dart';
import 'package:flutter_expense_tracker_app/core/theme/app_colors.dart';
import 'package:flutter_expense_tracker_app/features/profile/domain/entity/change_password_entity.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/cubit/change_password_cubit.dart';
import 'package:flutter_expense_tracker_app/features/profile/presentation/cubit/change_password_state.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/app_back_app_bar.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_button.dart';
import 'package:flutter_expense_tracker_app/features/shared/widgets/common_text_field.dart';

@RoutePage()
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscureCurrent = true;
  bool obscureNew = true;
  bool obscureConfirm = true;

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLanguage.of(context);

    return Scaffold(
      appBar: AppBackAppBar(title: l10n.changePassword),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              CommonTextField(
                controller: currentPasswordController,
                hintText: l10n.currentPassword,
                prefixIcon: Icons.lock_outline,
                obsecureText: obscureCurrent,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obscureCurrent = !obscureCurrent;
                    });
                  },
                  icon: Icon(
                    obscureCurrent
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CommonTextField(
                controller: newPasswordController,
                hintText: l10n.newPassword,
                prefixIcon: Icons.lock_outline,
                obsecureText: obscureNew,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obscureNew = !obscureNew;
                    });
                  },
                  icon: Icon(
                    obscureNew
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CommonTextField(
                controller: confirmPasswordController,
                hintText: l10n.confirmNewPassword,
                prefixIcon: Icons.lock_outline,
                obsecureText: obscureConfirm,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      obscureConfirm = !obscureConfirm;
                    });
                  },
                  icon: Icon(
                    obscureConfirm
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              BlocConsumer<ChangePasswordCubit, ChangePasswordState>(
                listener: (context, state) {
                  if (state is ChangePasswordSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.passwordChangedSuccessfully),
                        backgroundColor: AppColors.success,
                      ),
                    );

                    currentPasswordController.clear();
                    newPasswordController.clear();
                    confirmPasswordController.clear();
                  }

                  if (state is ChangePasswordFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: AppColors.error,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is ChangePasswordLoading;
                  return CommonButton(
                    title: isLoading ? l10n.updating : l10n.updatePassword,
                    isLoading: isLoading,
                    onPressed: () {
                      if (isLoading) return;

                      if (currentPasswordController.text.isEmpty ||
                          newPasswordController.text.isEmpty ||
                          confirmPasswordController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.pleaseFillAllFields)),
                        );
                        return;
                      }

                      if (newPasswordController.text.length < 6) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.passwordMinLength)),
                        );
                        return;
                      }

                      if (newPasswordController.text !=
                          confirmPasswordController.text) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.passwordsDoNotMatch)),
                        );
                        return;
                      }

                      context.read<ChangePasswordCubit>().changePassword(
                        ChangePasswordEntity(
                          currentPassword: currentPasswordController.text,
                          newPassword: newPasswordController.text,
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
