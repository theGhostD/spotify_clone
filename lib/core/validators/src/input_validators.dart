abstract class InputValidator {
  static bool checkEmailValidity(String email) {
    final regex = RegExp(r'^[a-z0-9+_]{3,}@[a-z]{3,}\.[a-z]{2,}$');
    return regex.hasMatch(email);
  }

  static bool checkPasswordValidity(String password) {
    final regex = RegExp(r'^(?=.*[0-9])(?=.*[a-zA-Z])(?=.*[!@#\$%\^&\*\(\)\-_=+\[\]\{\}\\|;:,<\.>\/\?~`]).+$');
    return regex.hasMatch(password);
  }
}
