// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_TW locale. All the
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
  String get localeName => 'zh_TW';

  static m0(datalist) => "輸入必須是以下允許的值之一：${datalist}。";

  static m1(jsonkey) => "JSON 輸入缺少必要的鍵名：${jsonkey}。";

  static m2(maxlength) => "輸入超過最大長度 ${maxlength} 個字元。";

  static m3(maxnum) => "輸入不得超過 ${maxnum}。";

  static m4(minlength) => "輸入短於最小長度 ${minlength} 個字元。";

  static m5(minnum) => "輸入不得少於 ${minnum}。";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty': MessageLookupByLibrary.simpleMessage('此欄位為必填。'),
        'input_error_invalid': MessageLookupByLibrary.simpleMessage('輸入值無效。'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('無錯誤。'),
        'input_error_pattern':
            MessageLookupByLibrary.simpleMessage('輸入不符合所需的模式。'),
        'input_error_validation':
            MessageLookupByLibrary.simpleMessage('輸入未通過自訂驗證。')
      };
}
