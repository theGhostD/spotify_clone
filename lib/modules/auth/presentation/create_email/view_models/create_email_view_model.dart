part of '../views/create_email_screen.dart';


class _CreateEmailScreenViewModel extends ViewModel {
  _CreateEmailScreenViewModel(super.context);
  
  final emailController = TextEditingController();


  final formkey = GlobalKey<FormState>();

  String? validator(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    if (!InputValidator.checkEmailValidity(value)) {
      return 'Invalid email format';
    }
   
    return null;
  }

bool get canProceed {
  return emailController.text.isNotEmpty; 
}







  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }
}
