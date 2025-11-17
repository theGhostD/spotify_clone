
part of '../views/create_name.dart';


class _CreateNameViewModel extends ViewModel {
  _CreateNameViewModel(super.context);


    final formkey = GlobalKey<FormState>();
      final nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

}