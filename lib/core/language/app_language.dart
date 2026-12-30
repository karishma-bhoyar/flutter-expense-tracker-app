import 'package:flutter/widgets.dart';
import 'package:flutter_expense_tracker_app/core/language/translations/app_localizations.dart';

class AppLanguage {
  static AppLocalizations of(BuildContext context) {
    return AppLocalizations.of(context)!;
  }
}
