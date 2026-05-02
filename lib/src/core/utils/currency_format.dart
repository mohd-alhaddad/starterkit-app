import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';

String formatSar(Object? amount, {String localeCode = 'ar'}) {
  if (amount == null) return _zero(localeCode);
  final value = amount is num
      ? amount.toDouble()
      : double.tryParse(amount.toString()) ?? 0;
  final formatter = NumberFormat.decimalPattern(localeCode);
  formatter.minimumFractionDigits = 0;
  formatter.maximumFractionDigits = 2;
  final formatted = formatter.format(value);
  return '$formatted ${_currencyLabel(localeCode)}';
}

String _zero(String localeCode) => '0 ${_currencyLabel(localeCode)}';

String _currencyLabel(String localeCode) =>
    localeCode == 'ar' ? 'ر.س' : 'SAR';

extension AmountString on String? {
  double get asAmount {
    if (this == null) return 0;
    return double.tryParse(this!) ?? 0;
  }
}

String contextLocaleCode() {
  try {
    final locale = Intl.getCurrentLocale();
    return locale.split('_').first;
  } catch (_) {
    return 'ar';
  }
}

String trKey(String key) => key.tr();
