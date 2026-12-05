// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de_DE locale. All the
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
  String get localeName => 'de_DE';

  static m0(datalist) =>
      "Die Eingabe muss einer der zulässigen Werte sein: ${datalist}.";

  static m1(jsonkey) =>
      "In der JSON-Eingabe fehlen die erforderlichen Schlüssel: ${jsonkey}.";

  static m2(maxlength) =>
      "Die Eingabe überschreitet die maximale Länge von ${maxlength} Zeichen.";

  static m3(maxnum) => "Die Eingabe darf höchstens ${maxnum} betragen.";

  static m4(minlength) =>
      "Die Eingabe ist kürzer als die minimale Länge von ${minlength} Zeichen.";

  static m5(minnum) => "Die Eingabe muss mindestens ${minnum} betragen.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty': MessageLookupByLibrary.simpleMessage(
            'Dieses Feld ist erforderlich.'),
        'input_error_invalid':
            MessageLookupByLibrary.simpleMessage('Ungültiger Eingabewert.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none':
            MessageLookupByLibrary.simpleMessage('Kein Fehler.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'Die Eingabe entspricht nicht dem erforderlichen Muster.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'Die Eingabe hat die benutzerdefinierte Validierung nicht bestanden.')
      };
}
