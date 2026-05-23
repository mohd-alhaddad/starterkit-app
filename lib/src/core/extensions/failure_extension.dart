import 'package:easy_localization/easy_localization.dart';
import 'package:starterkit_mobile/generated/codegen_loader.g.dart';
import 'package:starterkit_mobile/src/core/network/error/failure.dart';

extension FailureExtension on Object {


  String get errorMsg{
    if (this is Failure) {
      return (this as Failure).errorMsg;
    } else {
      return LocaleKeys.something_went_wrong.tr();
    }
  }
}