A customizable, pure-Dart form validator for text input checks.

**Contents**: [Overview](#overview) · [Use cases](#use-cases) · [Input controls](#input-controls-types-and-attributes) · [Single-field validation](#single-field-validation-email-the-shortest-path) · [Built-in input presets](#built-in-input-presets) · [Pure Dart integration](#integration-pure-dart-cli--server--any-dart) · [Flutter integration](#integration-flutter) · [Sharing validation across projects](#sharing-validation-across-projects)

## Overview

frmv is a customizable form validator for text input checks, written in pure Dart and inspired by HTML5 form validation.

`InputType` mirrors the HTML input types (`text`, `email`, `url`, `tel`, `phone`, `date`, ...) and adds the ones backend forms need (`integer`, `float` with 2 or 4 decimal places, `boolean`, `jsonpair`). `InputText` carries the familiar attributes (`maxlength`, `minlength`, `pattern`, `require`) plus `datalist` for allowed values and `validation` for custom checks.

The implementation stays small: four dependencies (`formz`, `intl`, `string_validator`, `basic_message`), no Flutter SDK, and no code generation to get started. Rules scale in two steps: adjust attributes per field, or wrap a recurring rule in your own input class. Error messages come localized in 11 languages, with app-wide switching for clients and per-connection switching for servers.

## Use cases

frmv is in production use in three kinds of projects:

- CLI tools: validate command input and fail with a meaningful error; the map-form `FormValidator` accepts dynamic field names straight from submitted data.
- Server backends: the same whole-form validation, with each connection's replies localized in that user's language (`formIntlError(locale: ...)`), never touching a global locale.
- Flutter client apps: `TextFormField.validator` wiring plus a typed form state (`FormzMixin` and `FormzSubmissionStatus`) for bloc/cubit-style submission lifecycles.

## Input controls: types and attributes

Type: text, password, email, url, tel, phone, boolean, integer, float, float2dp, float4dp, date, time, datetime, jsonpair, other.  
Attr: text, require, type, maxlength, minlength, datalist, pattern, validation.  
Attr: maxnum, minnum (integer and float only)  
Attr: jsonkey (jsonpair only)  

## Single-field validation: Email (the shortest path)

Validation with a regular expression
```dart
final pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
final regexpEmail = RegExp(pattern);
final email = 'abc@example.com';
final inputText = InputText(email, pattern: regexpEmail);
final inputError = inputText.validity(email);
if (inputError != null) print(inputError.text(inputText));
```

Validation with a custom function
```dart
bool isEmail(String email) {
  int p1 = email.indexOf('@');
  if (p1 == -1) return false;
  final p2 = email.indexOf('.', p1);
  return (p1 > 1 && p2 > p1++) ? true : false;
}

final email = 'abc@example.com';
final inputText = InputText(email, validation: isEmail);
final inputError = inputText.validity(email);
if (inputError != null) print(inputError.text(inputText));
```

Validation with a built-in input class
```dart
final email = 'abc@example.com';
// single-line code
final isValid = EmailInput.dirty(InputText(email)).isValid;
```

Validation with a datalist (allowed values)
```dart
final email = 'adm@example.com';
final whitelist = ['adm@example.com', 'webmaster@example.com'];
// single-line code, the datalist attribute doubles as a whitelist
final isValid = EmailInput.dirty(InputText(email, datalist: whitelist)).isValid;
```

## Built-in input presets
```dart
bool isValid = false;
String text = 'text input text';

/// text input (max length 255)
isValid = TinyTextInput.dirty(InputText(text)).isValid;
/// text input (max length 65535, 2^8-1)
isValid = TextInput.dirty(InputText(text)).isValid;
/// text input (max length 16777215, 2^16-1)
isValid = MediumTextInput.dirty(InputText(text)).isValid;
/// text input (max length 4294967295, 2^32-1)
isValid = LongTextInput.dirty(InputText(text)).isValid;

text = '123';
/// unsigned int input (0~255)
isValid = TinyIntInput.dirty(InputText(text)).isValid;
/// unsigned int input (0~65536)
isValid = SmallIntInput.dirty(InputText(text)).isValid;
/// unsigned int input (0~16777215)
isValid = MediumIntInput.dirty(InputText(text)).isValid;
/// unsigned int input (0~4294967295)
isValid = IntInput.dirty(InputText(text)).isValid;
/// unsigned int input (0~9007199254740992)
isValid = BigIntInput.dirty(InputText(text)).isValid;

text = '{"firstname": "H", "lastname": "G"}';
/// json(k,v) text input (max length 65535, 2^8-1)
isValid = JsonPairInput.dirty(InputText(text)).isValid;
/// json(k,v) text input (max 16777215, 2^16-1)
isValid = MediumJsonPairInput.dirty(InputText(text)).isValid;

text = 'abc@example.com';
/// email input (max length 255)
isValid = EmailInput.dirty(InputText(text)).isValid;

text = 'https://pub.dev/publishers/iche2.com/packages';
/// url input (max length 65535, 2^16-1)
isValid = UrlInput.dirty(InputText(text)).isValid;
/// boolean input (0 or 1)
isValid = BooleanInput.dirty(InputText(text)).isValid;

/// secure password input
isValid = PasswordInput.dirty(InputText(text)).isValid;

text = '123456';
/// Six-digit integer input, verification code.
isValid = Int6CodeInput.dirty(InputText(text)).isValid;

text = '1741052091135819000';
/// 10-digit timestamp input (1970-01-01T00:00:00 ~ 2038-01-19T03:14:00)
isValid = TimeStamp10Input.dirty(InputText(text.substring(0,10))).isValid;
/// 13-digit timestamp input (1970-01-01T00:00:00 ~ 3001-01-01T00:00:00)
isValid = TimeStamp13Input.dirty(InputText(text.substring(0,13))).isValid;
/// 16-digit timestamp input (1970-01-01T00:00:00 ~ 3013-04-23T05:33:04)
isValid = TimeStamp16Input.dirty(InputText(text.substring(0,16))).isValid;
```

### Roll your own preset

When the built-in attributes cannot express a rule you need across a project, wrap it as your own reusable preset class — the same way frmv's built-ins are written:

```dart
import 'package:frmv/frmv.dart';
import 'package:frmv/formz.dart' as formz;

/// your own preset: postal code as a reusable input class
class PostalCodeInput extends formz.FormzInput<InputText, InputError> {
  PostalCodeInput.pure(super.value) : super.pure();
  PostalCodeInput.dirty(super.value) : super.dirty();

  @override
  InputError? validator(InputText value) {
    value.type = InputType.text;
    value.maxlength = 10;
    value.validation = (text) => RegExp(r'^\d{5,6}$').hasMatch(text);
    return value.validity(value.text);
  }
}

void main() {
  print(PostalCodeInput.dirty(InputText('100081')).isValid); // true
  print(PostalCodeInput.dirty(InputText('abc')).isValid); // false
}
```

Your preset classes plug into everything below unchanged: the map-form `FormValidator`, the typed form state, and per-field localized feedback via `displayError`.

## Integration: Pure Dart (CLI / server / any Dart)

### Third-party dependency sub-libraries

The root library `package:frmv/frmv.dart` only exposes frmv's own API. Raw types of the third-party dependencies are available through dedicated sub-library entrypoints (no extra dependency declaration needed in your pubspec). The examples above rely on the root import alone; the whole-form chapters below also draw in the dependency sub-libraries:

```dart
import 'package:frmv/frmv.dart';
import 'package:frmv/formz.dart' as formz;             // FormzInput, FormzMixin, ...
import 'package:frmv/intl.dart' as intl;               // Intl.defaultLocale, ...
import 'package:frmv/string_validator.dart' as sv;     // isEmail, isNumeric, ...
import 'package:frmv/basic_message.dart' as bm;        // MessageEnum, MessageEngine, ...
```

### Whole-form validation: FormValidator (map form)

`FormValidator` builds on `formz` form state and has no Flutter dependency, so the same whole-form validation runs anywhere Dart runs — CLI tools, server backends, and Flutter apps alike.

```dart
import 'package:frmv/frmv.dart';
import 'package:frmv/formz.dart' as formz;
import 'dart:io' show exit; // CLI/server only

final submitData = {'email': 'abc@example.com', 'password': 'aB@12345'};

Map<String, formz.FormzInput> inputValidator = {};
if (submitData case {'email': String email_, 'password': String password_}) {
  inputValidator['email'] = EmailInput.dirty(InputText(email_));
  inputValidator['password'] = PasswordInput.dirty(InputText(password_));
}

if (inputValidator.isEmpty) {
  print('bad request, required fields ${submitData.keys.join(', ')}');
  exit(1);
}

final formValidator = FormValidator(submitData, inputValidator);
if (formValidator.isNotValid) {
  print('bad request, input error');
  print(formValidator.formError);                      // unlocalized English
  print(formValidator.formIntlError());                // app default language (client-style)
  print(formValidator.formIntlError(locale: 'ja_JP')); // per-connection language (server-style; requires the Localization init below)
  exit(1);
}

print(formValidator.formData); // validated fields only, ready to process
```

Validate first, then take the data: `formData` collects only the fields that currently pass validation (keyed by field name, values as text) — the common "check, then hand the payload to the next layer" step for forwarding, persisting, or logging.

### Whole-form state (formz idiom)

Beyond the dynamic map form of `FormValidator`, frmv's predefined inputs support the typed form-state idiom shown in formz's `LoginForm` example, all pure Dart. Fields are named properties and `FormzMixin` aggregates their validation:

```dart
import 'package:frmv/frmv.dart';
import 'package:frmv/formz.dart' as formz;

class LoginForm with formz.FormzMixin {
  LoginForm({EmailInput? email, PasswordInput? password})
      : email = email ?? EmailInput.pure(InputText('')),
        password = password ?? PasswordInput.pure(InputText(''));

  final EmailInput email;
  final PasswordInput password;

  @override
  List<formz.FormzInput> get inputs => [email, password];
}

void main() {
  final initial = LoginForm();
  print(initial.isValid); // false (pure: nothing touched yet)

  final form = LoginForm(
    email: EmailInput.dirty(InputText('abc@example.com')),
    password: PasswordInput.dirty(InputText('aB@12345')),
  );
  print(form.isValid); // true
}
```

Notes:

- frmv's `InputText` value object is not const-able, so field defaults are written as non-const fallbacks (`email ?? EmailInput.pure(InputText(''))`) instead of formz's `const Username.pure()`.
- Keep the state class immutable: on every field change build a new `LoginForm` with the updated dirty input (bloc/cubit style).
- Per-field feedback: `form.email.displayError?.intl(form.email.value)` (localized, see the Localization chapter below); whole-form feedback via `FormValidator.formIntlError()` in the chapter above.
- Validate first, then take the data — the most common flow. For a single field, read the typed value directly: `form.email.value.text`. For the whole form, add a `formData` getter to the state class (the typed counterpart of `FormValidator.formData`); field names live in the class, so the getter belongs there rather than on `FormzMixin`:

  ```dart
  /// in LoginForm: only fields that currently pass validation are included
  Map<String, String> get formData => {
        if (email.isValid) 'email': email.value.text,
        if (password.isValid) 'password': password.value.text,
      };
  ```

Prefer the typed idiom when you want named, compile-checked fields in application code; reach for the map form when field names only exist at runtime (CLI flags, request bodies, and the like).

#### Submission lifecycle (`FormzSubmissionStatus`)

Validation (`isValid`) answers "is the data valid"; `FormzSubmissionStatus` answers "where is the submission": `initial` → `inProgress` → `success` / `failure` / `canceled`. Add it as a field, gate the submit button with `canSubmit`, and drive the state transitions in `submit()`:

```dart
class LoginForm with formz.FormzMixin {
  LoginForm({
    EmailInput? email,
    PasswordInput? password,
    this.status = formz.FormzSubmissionStatus.initial,
  })  : email = email ?? EmailInput.pure(InputText('')),
        password = password ?? PasswordInput.pure(InputText(''));

  final EmailInput email;
  final PasswordInput password;
  final formz.FormzSubmissionStatus status;

  /// submit-button gate: data valid and no submission in flight
  bool get canSubmit => isValid && !status.isInProgressOrSuccess;

  @override
  List<formz.FormzInput> get inputs => [email, password];

  /// Optional parameters keep the current value; to reset, pass an explicit
  /// replacement (`status: FormzSubmissionStatus.initial`, or a fresh
  /// `EmailInput.pure(...)` for a field).
  LoginForm copyWith({
    EmailInput? email,
    PasswordInput? password,
    formz.FormzSubmissionStatus? status,
  }) =>
      LoginForm(
        email: email ?? this.email,
        password: password ?? this.password,
        status: status ?? this.status,
      );

  Future<LoginForm> submit() async {
    if (!canSubmit) return this;
    final submitting = copyWith(status: formz.FormzSubmissionStatus.inProgress);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    // a real app: await api.login(...), then success or failure
    return submitting.copyWith(status: formz.FormzSubmissionStatus.success);
  }
}
```

The `FormzSubmissionStatusX` predicates drive the UI: `isInProgressOrSuccess` disables the submit button and shows a loading indicator (double-submit guard), `isFailure` renders the server-rejection message, `isCanceled` returns the form to an editable state. Full runnable version: `example/frmv_example_form_state.dart`.

### Localization (i18n)

Input error messages follow the `MessageEnum` / `MessageEngine` contract (from `basic_message`) with a thin frmv glue layer (`FormMessageProvider` + `MessageBridge`). frmv ships built-in translations for:

| Locale | Language |
| --- | --- |
| `en_US` | English (baseline / fallback) |
| `zh_CN` | Chinese Simplified |
| `zh_TW` | Chinese Traditional |
| `de_DE` | German |
| `es_ES` | Spanish (Spain) |
| `es_419` | Spanish (Latin America) |
| `fr_FR` | French |
| `ja_JP` | Japanese |
| `ko_KR` | Korean |
| `pt_BR` | Portuguese (Brazil) |
| `ru_RU` | Russian |

Three ways to render an `InputError`:

- `error.text(input)` — default (unlocalized) English text, placeholders substituted.
- `error.intl(input)` — localized via `Intl.defaultLocale` (client-style app-wide language).
- `error.intlLocale(input, locale)` — localized in an explicit locale without touching `Intl.defaultLocale` (server-style per-connection language).

#### Initialization (once at startup)

```dart
import 'package:frmv/frmv.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:frmv/i10n/messages_all.dart';

Intl.defaultLocale = 'zh_CN';                     // app-wide default language (client)
MessageBridge.loader = initializeMessages;        // generated loader hook
await MessageBridge.preload(['zh_CN', 'en_US']);  // load tables once; servers: every locale you serve
ME.init(FormMessageProvider(Intl.defaultLocale)); // bind the engine to the default locale
```

Runnable versions: per-field feedback in the Whole-form state chapter, whole-form feedback in the FormValidator chapter, Flutter wiring in the Flutter chapter.

A few things worth knowing:

- `MessageBridge.load` / `preload` registers a per-locale provider with `ME.initLocale` and loads the generated message table exactly once; repeated calls reuse the in-flight or completed future.
- Client mode does a one-time global switch (`Intl.defaultLocale` + `ME.init`); server mode never mutates `Intl.defaultLocale` — pass an explicit locale per call (`error.intlLocale(...)`, `FormValidator.formIntlError(locale: ...)`), so concurrent connections can use different languages.
- A locale that was never loaded falls back to the English baseline message (with placeholders substituted), so an unexpected language never crashes the request.

## Integration: Flutter

frmv has no Flutter SDK dependency by design; it plugs into Flutter through `TextFormField.validator` callbacks and `formz` form state. Complete the Localization initialization once at app startup, then:

```dart
TextFormField(
  // The validator receives the text that the user has entered.
  validator: (value) {
    final input = EmailInput.dirty(InputText(value ?? ''));
    if (input.isNotValid) {
      return input.displayError?.intl(input.value); // localized feedback
    }
    return null;
  },
),
```

For whole-form submission, collect the field values into the same `FormValidator` shown in the FormValidator chapter and read `formIntlError()`; the same code runs on mobile, desktop and web. The typed form state (`LoginForm` with `FormzMixin` + `FormzSubmissionStatus`) from the chapter above is what your bloc/cubit or `setState` holder carries; the `canSubmit` gate drives the submit button. A widget-level wrapper around Flutter's `Form` is not provided yet; `formz`'s form state handling is the intended foundation for that integration.

## Sharing validation across projects

If a CLI tool, a server daemon and a Flutter GUI app all need similar field or form validation, put the rules in one package and let all three depend on it. That package usually holds your preset input classes (see [Roll your own preset](#roll-your-own-preset)) and the form-state classes built on top of them. Since frmv itself is pure Dart, the shared package runs unchanged in every environment: fix a rule or a translation once and every project picks it up, and validation behaves identically on each platform. The author's own projects are organized this way.

