part of '../frmv.dart';

/// Text Input Control
///
/// Attributes：text, require, type, maxlength, minlength, datalist, pattern, validation
/// Attributes: maxnum, minnum (integer and float only)
/// Attributes: jsonkey (jsonpair only)

/// input value type; a technical identifier set, not a message resource.
///
/// Consumers that need a display label can resolve it in their own message
/// resources via an ICU `select` on the enum instance (`MessageEngine`
/// normalizes enum values to their names).
enum InputType {
  text,
  password,
  email,
  url,
  tel,
  phone,
  boolean,
  integer,
  float,
  float2dp,
  float4dp,
  date,
  time,
  datetime,
  jsonpair,
  other,
}

class InputText {
  InputText(
    this.text, {
    this.require = true,
    this.type,
    this.maxlength,
    this.minlength,
    this.maxnum,
    this.minnum,
    this.datalist,
    this.jsonkey,
    this.pattern,
    this.validation,
  });

  late int? maxlength;
  late int? minlength;
  late InputType? type;
  late num? maxnum;
  late num? minnum;

  final RegExp? pattern;
  final String text;
  final bool require;

  late List<String>? datalist;
  late List<String>? jsonkey;
  late bool Function(String text)? validation;

  InputError? validity(String text) {
    if (type.runtimeType == Null) {
      type = InputType.text;
    }
    if (require) {
      if (text.runtimeType == Null) {
        return InputError.none;
      }
      if (text.isEmpty) {
        return InputError.empty;
      }
    }
    if (text.isNotEmpty) {
      if (maxlength case int maxlength_) {
        if (text.length > maxlength_) {
          return InputError.maxlength;
        }
      }
      if (minlength case int minlength_) {
        if (text.length < minlength_) {
          return InputError.minlength;
        }
      }

      /// jsonpair
      if (type == InputType.jsonpair) {
        if (!sv_.isJson(text)) {
          return InputError.invalid;
        } else {
          if (jsonkey case List<String> jsonkey_) {
            final jdat = jsonDecode(text) as Map<String, dynamic>;
            final jkey = jdat.keys;
            var notexistkey = false;
            for (var key_ in jsonkey_) {
              if (!jkey.contains(key_)) {
                notexistkey = true;
                break;
              }
            }
            if (notexistkey) {
              return InputError.jsonkey;
            }
          }
        }
      }

      /// number
      if (type == InputType.integer || type == InputType.float) {
        if (!sv_.isNumeric(text)) {
          return InputError.invalid;
        }
        if (type == InputType.integer) {
          if (maxnum.runtimeType != Null && (sv_.toInt(text) > maxnum!)) {
            return InputError.maxnum;
          }
          if (minnum.runtimeType != Null && (sv_.toInt(text) < minnum!)) {
            return InputError.minnum;
          }
        }
        if (type == InputType.float) {
          if (maxnum.runtimeType != Null && (sv_.toFloat(text) > maxnum!)) {
            return InputError.maxnum;
          }
          if (minnum.runtimeType != Null && (sv_.toFloat(text) < minnum!)) {
            return InputError.minnum;
          }
        }
      }

      if (datalist case List<String> datalist_) {
        if (datalist_.isNotEmpty && !datalist_.contains(text)) {
          return InputError.datalist;
        }
      }
      if (pattern case RegExp pattern_) {
        if (!pattern_.hasMatch(text)) {
          return InputError.pattern;
        }
      }
      if (validation case bool Function(String) validation_) {
        if (!validation_(text)) {
          return InputError.validation;
        }
      }
    }

    return null;
  }
}

extension InputErrorExtension on InputError {
  /// runtime args of this error, taken from the input
  Map<String, Object> args(InputText input) {
    return switch (this) {
      InputError.maxlength => {'maxlength': input.maxlength ?? 0},
      InputError.minlength => {'minlength': input.minlength ?? 0},
      InputError.maxnum => {'maxnum': input.maxnum ?? 0},
      InputError.minnum => {'minnum': input.minnum ?? 0},
      InputError.datalist => {'datalist': input.datalist?.join(',') ?? ''},
      InputError.jsonkey => {'jsonkey': input.jsonkey?.join(',') ?? ''},
      _ => const {},
    };
  }

  /// default (unlocalized) error text
  String text(InputText input) {
    var result = msg;
    args(input).forEach((key, value) {
      result = result.replaceAll('{$key}', value.toString());
    });
    return result;
  }

  /// localized error text via MessageEngine (English fallback if uninitialized)
  String intl(InputText input) => ME.tr(this, args: args(input));

  /// localized error text in an explicit [locale], without touching
  /// `Intl.defaultLocale` (server-side per-connection language);
  /// ensure the locale was loaded via [MessageBridge.load] first
  String intlLocale(InputText input, String locale) =>
      ME.tr(this, args: args(input), locale: locale);
}
