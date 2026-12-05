// ignore_for_file: unused_element_parameter

part of '../frmv.dart';

typedef ME = MessageEngine;
typedef ML = MessageLevel;
typedef MP = FormMessageProvider;

typedef MDE = InputError;

enum InputError implements MessageEnum {
  /// input_error_invalid
  invalid(
    10200,
    'input_error_invalid',
    'Invalid input value.',
    'Input value does not match its declared input type.',
  ),

  /// input_error_empty
  empty(
    10201,
    'input_error_empty',
    'This field is required.',
    'A required field was left empty.',
  ),

  /// input_error_none
  none(
    10202,
    'input_error_none',
    'No error.',
    'No error detected; placeholder for the no-error state.',
  ),

  /// input_error_maxlength
  maxlength(
    10203,
    'input_error_maxlength',
    'Input exceeds the maximum length of {maxlength} characters.',
    'Input is longer than the allowed maximum; {maxlength} is the maximum number of characters.',
    param: {'maxlength': 10},
  ),

  /// input_error_minlength
  minlength(
    10204,
    'input_error_minlength',
    'Input is shorter than the minimum length of {minlength} characters.',
    'Input is shorter than the required minimum; {minlength} is the minimum number of characters.',
    param: {'minlength': 3},
  ),

  /// input_error_maxnum
  maxnum(
    10205,
    'input_error_maxnum',
    'Input must be at most {maxnum}.',
    'Numeric input is greater than the allowed maximum; {maxnum} is the maximum value.',
    param: {'maxnum': 100},
  ),

  /// input_error_minnum
  minnum(
    10206,
    'input_error_minnum',
    'Input must be at least {minnum}.',
    'Numeric input is less than the required minimum; {minnum} is the minimum value.',
    param: {'minnum': 1},
  ),

  /// input_error_datalist
  datalist(
    10207,
    'input_error_datalist',
    'Input must be one of the allowed values: {datalist}.',
    'Input value is not one of the allowed options; {datalist} is the comma-joined list of allowed values.',
    param: {'datalist': 'option1, option2'},
  ),

  /// input_error_jsonkey
  jsonkey(
    10208,
    'input_error_jsonkey',
    'JSON input is missing the required keys: {jsonkey}.',
    'JSON input lacks required keys; {jsonkey} is the comma-joined list of required key names.',
    param: {'jsonkey': 'key1, key2'},
  ),

  /// input_error_pattern
  pattern(
    10209,
    'input_error_pattern',
    'Input does not match the required pattern.',
    'Input value failed the configured regular expression pattern.',
  ),

  /// input_error_validation
  validation(
    10210,
    'input_error_validation',
    'Input failed the custom validation.',
    'Input value was rejected by the custom validation function.',
  ),
  ;

  @override
  final int code;
  @override
  final String key;
  @override
  final String msg;
  @override
  final Map<String, Object> param;
  @override
  final String desc;
  @override
  final MessageLevel level;
  @override
  final int exit;

  const InputError(
    this.code,
    this.key,
    this.msg,
    this.desc, {
    this.param = const {},
    this.level = ML.WARNING,
    this.exit = 1,
  });
}
