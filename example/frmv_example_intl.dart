import 'package:frmv/frmv.dart';

// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:frmv/i10n/messages_all.dart';

void exampleInputBoolean11() {
  final inputText = InputText('a');
  final inputBoolean = BooleanInput.dirty(inputText);
  print(inputBoolean.value.text);
  print(inputBoolean.isValid);
  print(inputBoolean.error);
  print(inputBoolean.displayError);
  print(inputBoolean.displayError?.text(inputText));

  InputError inputError = inputBoolean.displayError as InputError;
  print(inputError.intl(inputText));

  // server-side per-connection language: resolve in an explicit locale
  print(inputError.intlLocale(inputText, 'zh_CN'));
  print(inputError.intlLocale(inputText, 'en_US'));
  // never-loaded locale falls back to the English default template
  print(inputError.intlLocale(inputText, 'fr_FR'));
}

void mainExampleInputBoolean() {
  print('---exampleInputBoolean11');
  exampleInputBoolean11();
}

void main() async {
  Intl.defaultLocale = 'zh_CN';
  MessageBridge.loader = initializeMessages;
  await MessageBridge.preload(['zh_CN', 'en_US']);
  ME.init(FormMessageProvider(Intl.defaultLocale));
  mainExampleInputBoolean();
}
