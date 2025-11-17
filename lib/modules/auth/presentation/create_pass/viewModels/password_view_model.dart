part of '../views/create_pass_screen.dart';

class _PasswordViewModel extends ViewModel {
  _PasswordViewModel(super.context);

  final formkey = GlobalKey<FormState>();

  final passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }
}
