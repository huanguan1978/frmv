// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en_US locale. All the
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
  String get localeName => 'en_US';

  static m0(datalist) =>
      "Input must be one of the allowed values: ${datalist}.";

  static m1(jsonkey) => "JSON input is missing the required keys: ${jsonkey}.";

  static m2(maxlength) =>
      "Input exceeds the maximum length of ${maxlength} characters.";

  static m3(maxnum) => "Input must be at most ${maxnum}.";

  static m4(minlength) =>
      "Input is shorter than the minimum length of ${minlength} characters.";

  static m5(minnum) => "Input must be at least ${minnum}.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('This field is required.'),
        'input_error_invalid':
            MessageLookupByLibrary.simpleMessage('Invalid input value.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('No error.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'Input does not match the required pattern.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'Input failed the custom validation.')
      };
}
