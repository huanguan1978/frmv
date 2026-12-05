// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru_RU locale. All the
// messages from the main program should be duplicated here with the same
// function name.
// @dart=2.12
// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = MessageLookup();

typedef String? MessageIfAbsent(String? messageStr, List<Object>? args);

class MessageLookup extends MessageLookupByLibrary {
  @override
  String get localeName => 'ru_RU';

  static m0(datalist) =>
      "Значение должно быть одним из допустимых: ${datalist}.";

  static m1(jsonkey) =>
      "В JSON-вводе отсутствуют обязательные ключи: ${jsonkey}.";

  static m2(maxlength) =>
      "Введённое значение превышает максимальную длину в ${maxlength} символов.";

  static m3(maxnum) => "Значение должно быть не более ${maxnum}.";

  static m4(minlength) =>
      "Введённое значение короче минимальной длины в ${minlength} символов.";

  static m5(minnum) => "Значение должно быть не менее ${minnum}.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('Это поле обязательно.'),
        'input_error_invalid': MessageLookupByLibrary.simpleMessage(
            'Недопустимое введённое значение.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('Нет ошибки.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'Значение не соответствует требуемому шаблону.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'Значение не прошло пользовательскую проверку.')
      };
}
