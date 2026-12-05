// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ko_KR locale. All the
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
  String get localeName => 'ko_KR';

  static m0(datalist) => "입력은 허용된 값 중 하나여야 합니다: ${datalist}.";

  static m1(jsonkey) => "JSON 입력에 필수 키가 없습니다: ${jsonkey}.";

  static m2(maxlength) => "입력이 최대 길이 ${maxlength}자를 초과했습니다.";

  static m3(maxnum) => "입력은 ${maxnum} 이하여야 합니다.";

  static m4(minlength) => "입력이 최소 길이 ${minlength}자에 미달했습니다.";

  static m5(minnum) => "입력은 ${minnum} 이상이어야 합니다.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('이 필드는 필수입니다.'),
        'input_error_invalid':
            MessageLookupByLibrary.simpleMessage('입력값이 유효하지 않습니다.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none': MessageLookupByLibrary.simpleMessage('오류가 없습니다.'),
        'input_error_pattern':
            MessageLookupByLibrary.simpleMessage('입력이 필요한 패턴과 일치하지 않습니다.'),
        'input_error_validation':
            MessageLookupByLibrary.simpleMessage('입력이 사용자 지정 유효성 검사에 실패했습니다.')
      };
}
