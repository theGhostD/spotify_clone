import 'package:flutter/material.dart';
import 'package:spotify_clone/config/constants/constants.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
part '../viewModels/create_name_view_model.dart';

class CreateNameScreen extends StatefulWidget {
  const CreateNameScreen({super.key});

  @override
  State<CreateNameScreen> createState() => _CreateNameScreenState();
}

class _CreateNameScreenState extends State<CreateNameScreen> {
  late final _viewModel = _CreateNameViewModel(context);

  @override
  Widget build(BuildContext context) {
    return PaddedScaffold(
      appBar: AppBar(
        title: Text(
          AppString.inputString.createAcct,
          style: AppTextStyles.text.mediumBold,
        ),
      ),
      body: Form(
        child: AutofillGroup(
          child: Column(
            spacing: 40,
            children: [
              CustomInput(
                controller: _viewModel.nameController,
                title: AppString.inputString.name,
                note: AppString.inputString.appear,

                keyboardType: TextInputType.name,
              ),


              Divider(),

              MyButton(
                label: AppString.action.createAccount,
                iscolored: false,
                onPressed: null,
                isSmallBtn: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
