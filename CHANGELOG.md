## 0.1.0

### Added
- Localized input errors in 11 locales (`en_US` baseline, `zh_CN`, `zh_TW`, `de_DE`, `es_ES`, `es_419`, `fr_FR`, `ja_JP`, `ko_KR`, `pt_BR`, `ru_RU`): app-wide language for clients, per-connection language for servers. Render with `InputError.intl(input)`, `intlLocale(input, locale)`, or `FormValidator.formIntlError({locale})` for whole-form output; see the Localization chapter in the README.
- Sub-library entrypoints for the dependencies, with no extra pubspec entries: `package:frmv/formz.dart`, `intl.dart`, `string_validator.dart`, `basic_message.dart` (import with a prefix).
- Validated-data extraction documented end to end: `FormValidator.formData` in the map-form chapter, and the typed `formData` getter pattern (per-field `form.email.value.text` for single fields) in the typed form-state chapter and `example/frmv_example_form_state.dart`.

### Changed
- Breaking: `InputTypeName` and `InputTextError` are replaced by the message-based `InputError`; `InputType` is now a plain input-type enum and `validity()` returns `InputError?`.
- Breaking: the root library no longer re-exports `formz` types; import `package:frmv/formz.dart` with a prefix.
- `intl_translation` moved to `dev_dependencies`.

## 0.0.3

- Upgrade intl_translation to ^0.21.0; aligns dart_style transitively to ^3.0.0, reducing friction with packages that require dart_style ^3.0.0.

## 0.0.2

- Update formz dependency; dart format .

## 0.0.1

- Initial version.
