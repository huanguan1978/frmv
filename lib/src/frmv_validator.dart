part of '../frmv.dart';

class FormValidator with FormzMixin {
  FormValidator(this.submitData, this.inputValidator);

  final Map<String, String> submitData;
  final Map<String, FormzInput> inputValidator;

  @override
  List<FormzInput> get inputs => inputValidator.values.toList();

  /// displayError
  Map<String, String> get formError {
    Map<String, String> err = {};
    inputValidator.forEach((name, validator) {
      if (validator.isNotValid) {
        InputText input = validator.value;
        InputError error = validator.displayError;
        err[name] = error.text(input);
      }
    });
    return err;
  }

  /// displayError, intl; with [locale], resolved in that explicit locale
  /// without touching `Intl.defaultLocale` (server-side per-connection
  /// language; the locale must be preloaded via MessageBridge first)
  Map<String, String> formIntlError({String? locale}) {
    Map<String, String> err = {};
    inputValidator.forEach((name, validator) {
      if (validator.isNotValid) {
        InputText input = validator.value;
        InputError error = validator.displayError;
        err[name] = locale == null
            ? error.intl(input)
            : error.intlLocale(input, locale);
      }
    });
    return err;
  }

  Map<String, String> get formData {
    Map<String, String> data = {};
    inputValidator.forEach((name, validator) {
      if (validator.isValid) {
        InputText input = validator.value;
        data[name] = input.text;
      }
    });
    return data;
  }
}
