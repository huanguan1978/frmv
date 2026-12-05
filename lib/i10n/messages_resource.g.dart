// Generated code. DO NOT EDIT.

// ignore_for_file: non_constant_identifier_names, depend_on_referenced_packages

import 'package:intl/intl.dart';

class L10nResource {
  static String input_error_invalid() {
    return Intl.message(
      'Invalid input value.',
      name: 'input_error_invalid',
      desc: 'Input value does not match its declared input type.',
    );
  }

  static String input_error_empty() {
    return Intl.message(
      'This field is required.',
      name: 'input_error_empty',
      desc: 'A required field was left empty.',
    );
  }

  static String input_error_none() {
    return Intl.message(
      'No error.',
      name: 'input_error_none',
      desc: 'No error detected; placeholder for the no-error state.',
    );
  }

  static String input_error_maxlength(Object? maxlength) {
    maxlength = maxlength ?? '10';
    return Intl.message(
      'Input exceeds the maximum length of {maxlength} characters.',
      name: 'input_error_maxlength',
      args: [maxlength],
      examples: const {'maxlength': '10'},
      desc:
          'Input is longer than the allowed maximum; {maxlength} is the maximum number of characters.',
    );
  }

  static String input_error_minlength(Object? minlength) {
    minlength = minlength ?? '3';
    return Intl.message(
      'Input is shorter than the minimum length of {minlength} characters.',
      name: 'input_error_minlength',
      args: [minlength],
      examples: const {'minlength': '3'},
      desc:
          'Input is shorter than the required minimum; {minlength} is the minimum number of characters.',
    );
  }

  static String input_error_maxnum(Object? maxnum) {
    maxnum = maxnum ?? '100';
    return Intl.message(
      'Input must be at most {maxnum}.',
      name: 'input_error_maxnum',
      args: [maxnum],
      examples: const {'maxnum': '100'},
      desc:
          'Numeric input is greater than the allowed maximum; {maxnum} is the maximum value.',
    );
  }

  static String input_error_minnum(Object? minnum) {
    minnum = minnum ?? '1';
    return Intl.message(
      'Input must be at least {minnum}.',
      name: 'input_error_minnum',
      args: [minnum],
      examples: const {'minnum': '1'},
      desc:
          'Numeric input is less than the required minimum; {minnum} is the minimum value.',
    );
  }

  static String input_error_datalist(Object? datalist) {
    datalist = datalist ?? 'option1, option2';
    return Intl.message(
      'Input must be one of the allowed values: {datalist}.',
      name: 'input_error_datalist',
      args: [datalist],
      examples: const {'datalist': 'option1, option2'},
      desc:
          'Input value is not one of the allowed options; {datalist} is the comma-joined list of allowed values.',
    );
  }

  static String input_error_jsonkey(Object? jsonkey) {
    jsonkey = jsonkey ?? 'key1, key2';
    return Intl.message(
      'JSON input is missing the required keys: {jsonkey}.',
      name: 'input_error_jsonkey',
      args: [jsonkey],
      examples: const {'jsonkey': 'key1, key2'},
      desc:
          'JSON input lacks required keys; {jsonkey} is the comma-joined list of required key names.',
    );
  }

  static String input_error_pattern() {
    return Intl.message(
      'Input does not match the required pattern.',
      name: 'input_error_pattern',
      desc: 'Input value failed the configured regular expression pattern.',
    );
  }

  static String input_error_validation() {
    return Intl.message(
      'Input failed the custom validation.',
      name: 'input_error_validation',
      desc: 'Input value was rejected by the custom validation function.',
    );
  }
}
