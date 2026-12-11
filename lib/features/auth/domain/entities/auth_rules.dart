/// Rules the server enforces on the sign-up inputs, checked on the device
/// first so a wrong value never costs a call.
abstract final class AuthRules {
  /// Length of a pseudo, as the `profiles.username` check constraint.
  static const pseudoMinLength = 3;
  static const pseudoMaxLength = 30;

  /// Digits of the one-time code Supabase emails.
  static const codeLength = 6;

  static final _pseudo = RegExp(
    '^[A-Za-z0-9_]{$pseudoMinLength,$pseudoMaxLength}\$',
  );

  // Loose on purpose: Supabase rejects the rest when it sends the code.
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static bool isValidPseudo(String pseudo) => _pseudo.hasMatch(pseudo.trim());

  static bool isValidEmail(String email) => _email.hasMatch(email.trim());

  static bool isValidCode(String code) => code.length == codeLength;
}
