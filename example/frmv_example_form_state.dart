import 'package:frmv/frmv.dart';
import 'package:frmv/formz.dart' as formz;

// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
import 'package:frmv/i10n/messages_all.dart';

/// Typed whole-form state, the formz idiom (formz README `LoginForm`):
/// fields are named properties, `FormzMixin` aggregates their validation.
///
/// [formz.FormzSubmissionStatus] tracks the submission lifecycle
/// (initial -> inProgress -> success/failure/canceled), separate from
/// validation: `isValid` answers "is the data valid", `status` answers
/// "where is the submission".
///
/// frmv's `InputText` value object is not const-able, so field defaults
/// are non-const fallbacks instead of formz's `const Username.pure()`.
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

  /// Validated data on demand, the typed counterpart of `FormValidator.formData`:
  /// only fields that currently pass validation are included. With named
  /// properties the field names live here in the class, so the map form of
  /// `formData` cannot be provided generically by `FormzMixin` itself.
  Map<String, String> get formData => {
        if (email.isValid) 'email': email.value.text,
        if (password.isValid) 'password': password.value.text,
      };

  @override
  List<formz.FormzInput> get inputs => [email, password];

  /// Optional parameters mean "keep the current value": passing null leaves
  /// the field unchanged, so a reset cannot be expressed as null — pass an
  /// explicit replacement instead (e.g. `status: FormzSubmissionStatus.initial`
  /// to return to the initial state, or a fresh `EmailInput.pure(...)`
  /// to clear a field). This keeps the common bloc/cubit update path
  /// (`copyWith(email: ...)` on every keystroke) a one-liner.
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

  /// simulated async submission; returns a new state per lifecycle stage
  Future<LoginForm> submit() async {
    if (!canSubmit) return this;
    final submitting = copyWith(status: formz.FormzSubmissionStatus.inProgress);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    // a real app: await api.login(...), then success or failure
    return submitting.copyWith(status: formz.FormzSubmissionStatus.success);
  }
}

void main() async {
  Intl.defaultLocale = 'zh_CN';
  MessageBridge.loader = initializeMessages;
  await MessageBridge.preload(['zh_CN']);
  ME.init(FormMessageProvider(Intl.defaultLocale));

  // initial state: pure, nothing touched -> no display error yet
  final initial = LoginForm();
  print('initial isValid: ${initial.isValid}, canSubmit: ${initial.canSubmit}');

  // user submits; invalid email -> localized per-field feedback
  var form = LoginForm(
    email: EmailInput.dirty(InputText('abc#abc.com')),
    password: PasswordInput.dirty(InputText('aB@12345')),
  );
  print('form isValid: ${form.isValid}, canSubmit: ${form.canSubmit}');
  if (form.email.isNotValid) {
    print('email: ${form.email.displayError?.intl(form.email.value)}');
  }

  // immutable update: fix the email, now the submit gate opens
  form = form.copyWith(email: EmailInput.dirty(InputText('abc@example.com')));
  print('fixed canSubmit: ${form.canSubmit}');
  print('formData: ${form.formData}'); // validated fields only, ready to submit

  // submission lifecycle: initial -> inProgress -> success
  final result = await form.submit();
  print('status: ${result.status}, isSuccess: ${result.status.isSuccess}');

  // double-submit guard: an already-in-flight form cannot resubmit
  final busy = form.copyWith(status: formz.FormzSubmissionStatus.inProgress);
  print('busy canSubmit: ${busy.canSubmit}');
}
