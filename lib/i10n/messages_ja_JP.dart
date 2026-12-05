// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ja_JP locale. All the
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
  String get localeName => 'ja_JP';

  static m0(datalist) => "入力は許可された値のいずれかである必要があります：${datalist}。";

  static m1(jsonkey) => "JSON 入力に必須キーがありません：${jsonkey}。";

  static m2(maxlength) => "入力が最大長 ${maxlength} 文字を超えています。";

  static m3(maxnum) => "入力は ${maxnum} 以下である必要があります。";

  static m4(minlength) => "入力が最小長 ${minlength} 文字に満たありません。";

  static m5(minnum) => "入力は ${minnum} 以上である必要があります。";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty': MessageLookupByLibrary.simpleMessage('この項目は必須です。'),
        'input_error_invalid':
            MessageLookupByLibrary.simpleMessage('入力値が無効です。'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('エラーはありません。'),
        'input_error_pattern':
            MessageLookupByLibrary.simpleMessage('入力が必要なパターンに一致しません。'),
        'input_error_validation':
            MessageLookupByLibrary.simpleMessage('入力がカスタム検証に失敗しました。')
      };
}
