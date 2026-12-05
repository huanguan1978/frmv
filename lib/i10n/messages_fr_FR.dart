// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr_FR locale. All the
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
  String get localeName => 'fr_FR';

  static m0(datalist) =>
      "La saisie doit être l\'une des valeurs autorisées : ${datalist}.";

  static m1(jsonkey) =>
      "La saisie JSON ne contient pas les clés requises : ${jsonkey}.";

  static m2(maxlength) =>
      "La saisie dépasse la longueur maximale de ${maxlength} caractères.";

  static m3(maxnum) => "La saisie doit être au plus ${maxnum}.";

  static m4(minlength) =>
      "La saisie est plus courte que la longueur minimale de ${minlength} caractères.";

  static m5(minnum) => "La saisie doit être au moins ${minnum}.";

  @override
  final Map<String, dynamic> messages =
      _notInlinedMessages(_notInlinedMessages);

  static Map<String, dynamic> _notInlinedMessages(Object? _) => {
        'input_error_datalist': m0,
        'input_error_empty':
            MessageLookupByLibrary.simpleMessage('Ce champ est obligatoire.'),
        'input_error_invalid': MessageLookupByLibrary.simpleMessage(
            'La valeur saisie n\'est pas valide.'),
        'input_error_jsonkey': m1,
        'input_error_maxlength': m2,
        'input_error_maxnum': m3,
        'input_error_minlength': m4,
        'input_error_minnum': m5,
        'input_error_none':
            MessageLookupByLibrary.simpleMessage('Aucune erreur.'),
        'input_error_pattern': MessageLookupByLibrary.simpleMessage(
            'La saisie ne correspond pas au modèle requis.'),
        'input_error_validation': MessageLookupByLibrary.simpleMessage(
            'La saisie n\'a pas passé la validation personnalisée.')
      };
}
