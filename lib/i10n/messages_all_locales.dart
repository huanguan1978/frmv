// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that looks up messages for specific locales by
// delegating to the appropriate library.
// @dart=2.12
// Ignore issues from commonly used lints in this file.
// ignore_for_file:implementation_imports, file_names
// ignore_for_file:unnecessary_brace_in_string_interps, directives_ordering
// ignore_for_file:argument_type_not_assignable, invalid_assignment
// ignore_for_file:prefer_single_quotes, prefer_generic_function_type_aliases
// ignore_for_file:comment_references

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';
import 'package:intl/src/intl_helpers.dart';

import 'messages_en_US.dart' deferred as messages_en_us;
import 'messages_zh_CN.dart' deferred as messages_zh_cn;
import 'messages_zh_TW.dart' deferred as messages_zh_tw;
import 'messages_de_DE.dart' deferred as messages_de_de;
import 'messages_es_ES.dart' deferred as messages_es_es;
import 'messages_es_419.dart' deferred as messages_es_419;
import 'messages_fr_FR.dart' deferred as messages_fr_fr;
import 'messages_ja_JP.dart' deferred as messages_ja_jp;
import 'messages_ko_KR.dart' deferred as messages_ko_kr;
import 'messages_pt_BR.dart' deferred as messages_pt_br;
import 'messages_ru_RU.dart' deferred as messages_ru_ru;

typedef Future<dynamic> LibraryLoader();
Map<String, LibraryLoader> _deferredLibraries = {
  'en_US': messages_en_us.loadLibrary,
  'zh_CN': messages_zh_cn.loadLibrary,
  'zh_TW': messages_zh_tw.loadLibrary,
  'de_DE': messages_de_de.loadLibrary,
  'es_ES': messages_es_es.loadLibrary,
  'es_419': messages_es_419.loadLibrary,
  'fr_FR': messages_fr_fr.loadLibrary,
  'ja_JP': messages_ja_jp.loadLibrary,
  'ko_KR': messages_ko_kr.loadLibrary,
  'pt_BR': messages_pt_br.loadLibrary,
  'ru_RU': messages_ru_ru.loadLibrary,
};

MessageLookupByLibrary? _findExact(String localeName) {
  switch (localeName) {
    case 'en_US':
      return messages_en_us.messages;
    case 'zh_CN':
      return messages_zh_cn.messages;
    case 'zh_TW':
      return messages_zh_tw.messages;
    case 'de_DE':
      return messages_de_de.messages;
    case 'es_ES':
      return messages_es_es.messages;
    case 'es_419':
      return messages_es_419.messages;
    case 'fr_FR':
      return messages_fr_fr.messages;
    case 'ja_JP':
      return messages_ja_jp.messages;
    case 'ko_KR':
      return messages_ko_kr.messages;
    case 'pt_BR':
      return messages_pt_br.messages;
    case 'ru_RU':
      return messages_ru_ru.messages;
    default:
      return null;
  }
}

/// User programs should call this before using [localeName] for messages.
Future<bool> initializeMessages(String? localeName) async {
  var availableLocale = Intl.verifiedLocale(
      localeName, (locale) => _deferredLibraries[locale] != null,
      onFailure: (_) => null);
  if (availableLocale == null) {
    return Future.value(false);
  }
  var lib = _deferredLibraries[availableLocale];
  await (lib == null ? Future.value(false) : lib());
  initializeInternalMessageLookup(() => CompositeMessageLookup());
  messageLookup.addLocale(availableLocale, _findGeneratedMessagesFor);
  return Future.value(true);
}

bool _messagesExistFor(String locale) {
  try {
    return _findExact(locale) != null;
  } catch (e) {
    return false;
  }
}

MessageLookupByLibrary? _findGeneratedMessagesFor(String locale) {
  var actualLocale =
      Intl.verifiedLocale(locale, _messagesExistFor, onFailure: (_) => null);
  if (actualLocale == null) return null;
  return _findExact(actualLocale);
}
