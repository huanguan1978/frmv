// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es_419 locale. All the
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
  String get localeName => 'es_419';

  static m0(datalist) =>
      "El valor ingresado debe ser uno de los valores permitidos: ${datalist}.";

  static m1(jsonkey) =>
      "La entrada JSON no contiene las claves obligatorias: ${jsonkey}.";

  static m2(maxlength) =>
      "El valor ingresado supera la longitud máxima de ${maxlength} caracteres.";

  static m3(maxnum) => "El valor ingresado debe ser como máximo ${maxnum}.";

  static m4(minlength) =>
      "El valor ingresado es menor que la longitud mínima de ${minlength} caracteres.";

  static m5(minnum) => "El valor ingresado debe ser al menos ${minnum}.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('Este campo es obligatorio.'),
        'input_error_invalid': MessageLookupByLibrary.simpleMessage(
            'El valor ingresado no es válido.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('Sin error.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'El valor ingresado no coincide con el patrón requerido.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'El valor ingresado no pasó la validación personalizada.')
      };
}
