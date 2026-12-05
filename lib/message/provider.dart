part of '../frmv.dart';

class FormMessageProvider<T extends MessageEnum> extends MessageProvider<T> {
  final String? _locale;

  FormMessageProvider([this._locale]);

  @override
  String resolve(T message, {Map<String, Object>? args}) {
    // final methodName = message.key.replaceAll('.', '_');
    return Intl.message(
      message.msg,
      name: message.key,
      args: args?.values.toList(),
      locale: _locale,
    );
  }
}

/// Thin glue layer bridging frmv's generated i10n tables to the static
/// `MessageEngine` (its per-locale registry, `ME.initLocale`).
///
/// Load each served locale once at startup via [load] or [preload] — the
/// generated `initializeMessages` from `i10n/messages_all.dart` is the
/// expected loader. After loading, resolve messages in an explicit locale
/// with `ME.tr(..., locale: ...)` (e.g. `InputErrorExtension.intlLocale`)
/// without mutating `Intl.defaultLocale`. For a locale that was never
/// loaded, `MessageEngine` falls back to the English default message.
class MessageBridge {
  /// Loader hook; assign the generated `initializeMessages` before use.
  static Future<void> Function(String locale)? loader;

  static final Map<String, Future<void>> _loading = {};

  /// Registers a per-locale provider with `ME.initLocale` and loads the
  /// locale's message table once via [loader]; repeated calls reuse the
  /// in-flight or completed future.
  static Future<void> load(String locale) {
    final loader_ = loader;
    if (loader_ == null) return Future.value();
    return _loading.putIfAbsent(locale, () async {
      ME.initLocale(FormMessageProvider<MessageEnum>(locale), locale);
      await loader_(locale);
    });
  }

  /// Loads several locales at startup.
  static Future<void> preload(Iterable<String> locales) =>
      Future.wait(locales.map(load));
}
