// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pt_BR locale. All the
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
  String get localeName => 'pt_BR';

  static m0(datalist) =>
      "O valor inserido deve ser um dos valores permitidos: ${datalist}.";

  static m1(jsonkey) =>
      "A entrada JSON não contém as chaves obrigatórias: ${jsonkey}.";

  static m2(maxlength) =>
      "O valor inserido excede o comprimento máximo de ${maxlength} caracteres.";

  static m3(maxnum) => "O valor inserido deve ser no máximo ${maxnum}.";

  static m4(minlength) =>
      "O valor inserido é menor que o comprimento mínimo de ${minlength} caracteres.";

  static m5(minnum) => "O valor inserido deve ser pelo menos ${minnum}.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('Este campo é obrigatório.'),
        'input_error_invalid': MessageLookupByLibrary.simpleMessage(
            'O valor inserido não é válido.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('Sem erro.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'O valor inserido não corresponde ao padrão exigido.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'O valor inserido falhou na validação personalizada.')
      };
}
